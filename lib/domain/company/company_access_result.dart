sealed class CompanyAccessResult {
  const CompanyAccessResult();
}

class CompanyAccessAllowed extends CompanyAccessResult {
  const CompanyAccessAllowed();
}

class CompanyNotFound extends CompanyAccessResult {
  const CompanyNotFound();
}

class CompanyDomainNotAllowed extends CompanyAccessResult {
  const CompanyDomainNotAllowed();
}

class CompanyMisconfigured extends CompanyAccessResult {
  const CompanyMisconfigured();
}
