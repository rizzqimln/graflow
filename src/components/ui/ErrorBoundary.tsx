import { Component, type ErrorInfo, type ReactNode } from 'react';

interface ErrorBoundaryProps {
  children: ReactNode;
}

interface ErrorBoundaryState {
  hasError: boolean;
  message: string;
}

export class ErrorBoundary extends Component<ErrorBoundaryProps, ErrorBoundaryState> {
  state: ErrorBoundaryState = { hasError: false, message: '' };

  static getDerivedStateFromError(error: Error): ErrorBoundaryState {
    return {
      hasError: true,
      message: error.message || 'An unexpected error occurred while loading Graflow.',
    };
  }

  componentDidCatch(error: Error, info: ErrorInfo) {
    console.error('Unhandled render error:', error, info.componentStack);
  }

  render() {
    if (!this.state.hasError) {
      return this.props.children;
    }

    return (
      <div className="study-grid-bg flex min-h-screen items-center justify-center px-4 py-8 text-text-primary">
        <div
          role="alert"
          className="glass-card flex w-full max-w-[460px] flex-col gap-4 p-[18px]"
        >
          <div className="flex flex-col gap-1">
            <h1 className="text-lg font-semibold leading-[1.3] text-text-primary">
              Something went wrong loading this page
            </h1>
            <p className="text-[13px] leading-[1.5] text-text-secondary">
              {this.state.message}
            </p>
          </div>
          <div className="flex flex-col gap-2 sm:flex-row">
            <button
              type="button"
              onClick={() => window.location.reload()}
              className="btn-glass-primary inline-flex min-h-[44px] items-center justify-center px-3.5 py-2 text-[13px] font-medium md:min-h-[34px]"
            >
              Reload Page
            </button>
            <a
              href="/"
              className="btn-glass-default inline-flex min-h-[44px] items-center justify-center px-3.5 py-2 text-[13px] font-medium md:min-h-[34px]"
            >
              Return Home
            </a>
          </div>
        </div>
      </div>
    );
  }
}
