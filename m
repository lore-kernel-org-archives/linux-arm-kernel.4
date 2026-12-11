Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1E141606A31A
	for <linux-arm-kernel@archiver.kernel.org>; Fri, 11 Dec 2026 09:12:12 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=3vPgiAch;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=nHONipDr
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:In-Reply-To:Content-Type:
	MIME-Version:References:Message-ID:Subject:Cc:To:From:Date:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=L/VtSscsrIn3Z4Qbc32j/+bx6+3ZZ+Nco8H8n8nN7mM=; b=3vPgiAchEDWIjGwIWZmH2edmsO
	ib8vr9v2ZQVPLiVp4ESUYC7vaCbZYAHqiyC9YHj9xel2/hemloGkfBfEn0ydCPdr42USLGtgXcBpS
	biYqMmFVfsBkDOJsr3+dzLdeab5AugC7kx4zcQhFscBjF0hoR8akJ+iQRgmOZpf/ycKR2GqcTXjUC
	41rhr9YEfunBuAZK11oDeuEI2xsXkLP0OJF382hGoMSv/A2Pz0aVamrbm46glX1SZeITfzvh/vt7J
	583pZUhzN4Mh8nS890+AiObf/KyWhIVpcrD0GSRdK7VPXF8nca0DdgR5Vzahi9PWjyoZd9Zq+6ra2
	4/BqnMIg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbwfd-00000000BLK-2gW8;
	Fri, 11 Dec 2026 09:12:05 +0000
Received: from tor.source.kernel.org ([2600:3c04:e001:324:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbwfc-00000000BIW-13Ny
	for linux-arm-kernel@lists.infradead.org;
	Fri, 11 Dec 2026 09:12:04 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 4A92261D4F;
	Fri, 11 Dec 2026 09:12:03 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 800831F0092B;
	Fri, 11 Dec 2026 09:12:01 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796980323;
	bh=L/VtSscsrIn3Z4Qbc32j/+bx6+3ZZ+Nco8H8n8nN7mM=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=nHONipDrm7Y7M6iEcnZME/nxa9AUpIQK7+eCKmw773wW4kwWxlE8Zkh05i9Yh+yb+
	 ANUKq4nfovhVOJN0rzycTJrIh6NS+k4KpXKh+eT2sYInw9uPmkUk0jYR5kfVyYY5ca
	 4H6Wjkx4f102qHHKVZ8Djsrx1xL7l4lhIMiMTMq2wdT1t/4I18IsZSr9a5hmx5/jJu
	 InhK6w01hQYpAvrKNnSBRKgGwCeuLfuHFkkO7vd7fevgrTjiDnUQ1x1ZIYahTJPGPv
	 CpNPnaj5Y7oO6oNPUb1C4MYF9v4xUVuaq5kEQGMHasgZrI5SBw2VtDIqne+3Dekicy
	 Fe46poyzKXaSg==
Date: Fri, 11 Dec 2026 09:11:58 +0000
From: Lee Jones <lee@kernel.org>
To: Linus Walleij <linusw@kernel.org>
Cc: Mark Brown <broonie@kernel.org>, Liam Girdwood <lgirdwood@gmail.com>,
	Ulf Hansson <ulfh@kernel.org>, mfd@lists.linux.dev,
	linux-pm@vger.kernel.org, linux-arm-kernel@lists.infradead.org,
	linux-kernel@vger.kernel.org
Subject: [GIT PULL] Immutable branch between MFD and Regulator due for the
 v7.5 merge window
Message-ID: <20261211091158.GI49569@kernel.org>
References: <20261202-ux500-epod-regulator-removal-v3-1-9778bff59110@kernel.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261202-ux500-epod-regulator-removal-v3-1-9778bff59110@kernel.org>
X-BeenThere: linux-arm-kernel@lists.infradead.org
X-Mailman-Version: 2.1.34
Precedence: list
List-Id: <linux-arm-kernel.lists.infradead.org>
List-Archive: <http://lists.infradead.org/pipermail/linux-arm-kernel/>
List-Post: <mailto:linux-arm-kernel@lists.infradead.org>
List-Help: <mailto:linux-arm-kernel-request@lists.infradead.org?subject=help>
List-Subscribe: <http://lists.infradead.org/mailman/listinfo/linux-arm-kernel>,
 <mailto:linux-arm-kernel-request@lists.infradead.org?subject=subscribe>
Sender: "linux-arm-kernel" <linux-arm-kernel-bounces@lists.infradead.org>
X-Spam-Status: No, score=-21.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,INCLUDES_PULL_REQUEST,
	MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,SPF_HELO_NONE,SPF_PASS
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Enjoy!

The following changes since commit 6628e7d4c6b25c8d18f1345e3a20d21829aae7e4:

  Linux 7.4-rc1 (2026-11-01 13:26:31 -0800)

are available in the Git repository at:

  https://git.kernel.org/pub/scm/linux/kernel/git/lee/mfd.git ib-mfd-regulator-ux500-v7.5

for you to fetch changes up to cd78a5e6eac2b5aa356f67aa7a24bbad41ec44cb:

  mfd/regulator: db8500-prcmu: Remove EPOD regulators (2026-12-09 15:41:52 +0000)

----------------------------------------------------------------
Immutable branch between MFD and Regulator due for the v7.5 merge window
-----BEGIN PGP SIGNATURE-----

iQIzBAABCAAdFiEEdrbJNaO+IJqU8IdIUa+KL4f8d2EFAmsbvjoACgkQUa+KL4f8
d2GhHw//Z9MRKJ6k17SOkBEJhtSWnCpxn4Pfp/fnHkn59SBcJ2Pi2sVx6e4zvaQK
3p3+fg6wYocbJHC4JCHb9pvi7eNMXQOtrl4LmcZVvB28wI9WIt6pjJvF12V2L6I1
Mv+gR29Gf+jjhKK6543jcwPutEej0nyr6kgqUBrhcQH8JMVSD3VnHgKDGn6qcuvx
ehXGSZ+sVPY6687oNY/irE9Wp6H3gN7IQjgkCDPFcHT2PbO7Diu3V63h7X+lftje
PWTV4vFzAe3CuH5Pds/FLUtuKLj+PAgrE/ARCgXMLzmWYrceJBt1OAZ+Z6Dq4LB8
azTKJWMwPa+nGMez7Ojuay6ZV2EtBq/rr53gg5w8ubY7+4iTNM+ve40H6C7dskbU
Qce78EotW86epU9s9SP9rKwvK3Y37ibTLA7iMUeHplUzu4GJBEDpzAQ2nBYOk8pl
uwYKzqvRtfYYZ7fhdPjSiNYMsTKTS+1sqlQmnt8eDrWuYpmaTL3MkdC6XD08HGhR
H4jvB+62DaRMCcOBJodmh8tLOmXWmMI48KIcRh13bS03+mAJmRbkUG4IFLhLVFdy
nUVyZZyo7tCNUyRbIAEFH6AZN3VMasykerZE3P74NkgxE7z1hHeA+JdPBo+b5KRi
wUWn90ItgrR45rB+EcCUMIm56+YOR0b2+PjVOp6O4crohuiyzk8=
=Fg8n
-----END PGP SIGNATURE-----

----------------------------------------------------------------
Linus Walleij (1):
      mfd/regulator: db8500-prcmu: Remove EPOD regulators

 arch/arm/mach-ux500/Kconfig            |   1 -
 drivers/mfd/db8500-prcmu.c             | 239 ----------------
 drivers/regulator/Kconfig              |  11 -
 drivers/regulator/Makefile             |   2 -
 drivers/regulator/db8500-prcmu.c       | 501 ---------------------------------
 drivers/regulator/dbx500-prcmu.c       | 155 ----------
 drivers/regulator/dbx500-prcmu.h       |  55 ----
 include/linux/regulator/db8500-prcmu.h |  38 ---
 8 files changed, 1002 deletions(-)
 delete mode 100644 drivers/regulator/db8500-prcmu.c
 delete mode 100644 drivers/regulator/dbx500-prcmu.c
 delete mode 100644 drivers/regulator/dbx500-prcmu.h
 delete mode 100644 include/linux/regulator/db8500-prcmu.h

-- 
Lee Jones

