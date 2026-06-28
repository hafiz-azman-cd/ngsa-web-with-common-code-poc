import { Button, Home } from '@ngsa/ngsa-common-code-web-poc';

export default function IndexPage() {
  return (
    <main className="page">
      <section className="hero">
        <p className="eyebrow">React + Node.js</p>
        <h1>NGSA Web POC is running.</h1>
        <p className="lede">
          This starter app is ready at port 3001 with an index route at the root path.
        </p>
      </section>

      <section className="showcase" aria-labelledby="shared-components-heading">
        <div className="showcase-header">
          <p className="eyebrow">Shared package</p>
          <h2 id="shared-components-heading">Components from @ngsa/ngsa-common-code-web-poc</h2>
          <p>
            The cards below are rendered directly from the private package installed via
            AWS CodeArtifact.
          </p>
        </div>

        <div className="component-grid">
          <article className="component-card">
            <h3>Home</h3>
            <div className="component-preview">
              <Home
                ctaLabel="Shared Home CTA"
                subtitle="This Home component is imported from the @ngsa package."
                title="Shared Home Component"
              />
            </div>
          </article>

          <article className="component-card">
            <h3>Button</h3>
            <div className="button-preview">
              <Button>Primary Button</Button>
              <Button variant="secondary">Secondary Button</Button>
            </div>
          </article>
        </div>
      </section>
    </main>
  );
}
