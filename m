Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E3710606A322
	for <linux-arm-kernel@archiver.kernel.org>; Thu,  3 Dec 2026 16:50:51 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=Q7LsmXA7;
	dkim=pass (1024-bit key) header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=foss header.b=oVvQTbio
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:In-Reply-To:Content-Type:
	MIME-Version:References:Message-ID:Subject:Cc:To:From:Date:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=19yx7ttTAwEF+Tzb8YJPk/Pzyr1h4WpzwDsYwRrj3HU=; b=Q7LsmXA7Htn3ep1VRiGLuIcKeB
	46I29An3JjVppAMLED8Wg+bH6SJQ0lloLdFWYJrGAwv21qURoGzqCJZRWezek8P75N6pkALjGOjad
	AesXM8WL8GI8lExlQ2HB7/lZLWm19E+RBpSj7XUSG0yJQps1XJF/9A0ZtoXlH8kkVRpVDirOu8jTQ
	t+dNK3wsgtfgoF1vTkbRAMp0H2c73rUQqJZzmQbaXBugBUX2VFsJYs+JRIvO/TwF6fcvK1oQROSzU
	jkTh8qKvw3S3gL7+Nk+RnsTXhBne2+l5EOVAut+MlixEEqrR4hLFDbIb+RNqo26V0TpUPgGkJ9sAA
	UymZUgPw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZA14-0000000FKbs-2hRf;
	Thu, 03 Dec 2026 16:50:42 +0000
Received: from foss.arm.com ([217.140.110.172])
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZA0z-0000000FKbS-0rET
	for linux-arm-kernel@lists.infradead.org;
	Thu, 03 Dec 2026 16:50:40 +0000
Received: from usa-sjc-imap-foss1.foss.arm.com (unknown [10.121.207.14])
	by usa-sjc-mx-foss1.foss.arm.com (Postfix) with ESMTP id EBB9E1477;
	Thu,  3 Dec 2026 08:50:32 -0800 (PST)
Received: from e129823.arm.com (e129823.arm.com [10.2.213.3])
	by usa-sjc-imap-foss1.foss.arm.com (Postfix) with ESMTPSA id 7ADB63F86F;
	Thu,  3 Dec 2026 08:50:33 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=simple/simple; d=arm.com; s=foss;
	t=1796316635; bh=foR5XqMkSZDPFEf8sNpC9HFEiMS2A/+4t7cudzmCbU4=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To:From;
	b=oVvQTbioGmw4WsttpwPN8yoIzxmCEfEaYPjaJefMkO37KM9E/2BLBu7W5tEDsO91s
	 Aj+LvUvsJv7SfguDHPHwh6NSZQO+wbNgpKuyaXIjB7K7lSu8YVA6wmT/asgjlGYenL
	 tdfhbtR88CTDy/4HEUBG14yyqAc1CLr22SJKQnrw=
Date: Thu, 3 Dec 2026 16:50:30 +0000
From: Yeoreum Yun <yeoreum.yun@arm.com>
To: Jonathan Cameron <jonathan.cameron@oss.qualcomm.com>
Cc: Yeoreum Yun <yeoreum.yun@arm.com>, linux-kernel@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	Lorenzo Pieralisi <lpieralisi@kernel.org>,
	Catalin Marinas <catalin.marinas@arm.com>,
	Suzuki Poulose <suzuki.poulose@arm.com>,
	Steven Price <steven.price@arm.com>,
	Sami Mujawar <sami.mujawar@arm.com>,
	"Aneesh Kumar K.V" <aneesh.kumar@kernel.org>,
	Jiri Pirko <jiri@resnulli.us>, GONG Ruiqi <gongruiqi1@huawei.com>,
	Jason Gunthorpe <jgg@ziepe.ca>, Mark Brown <broonie@kernel.org>
Subject: Re: [PATCH RFC v2 0/6] firmware: arm_firme: introduce FIRME support
 for host attestation
Message-ID: <axGd1rT5M64jXE0M@e129823.arm.com>
References: <20261127-firme_interface-v2-0-ab88b2d0b4e0@arm.com>
 <20261202141657.000002ba@oss.qualcomm.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261202141657.000002ba@oss.qualcomm.com>
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261203_085037_340059_1A269275 
X-CRM114-Status: GOOD (  24.42  )
X-Spam-Score: -4.4 (----)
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
X-Spam-Status: No, score=-15.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,MAILING_LIST_MULTI,
	MENTIONS_GIT_HOSTING,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Jonathan

> 
> > This RFC patch series introduces the arm_firme, which provides
> > the common APIs used to firme service driver implementation.
> > each firme service driver would be implmented based on the smccc-bus
> > with common APIs and add firme attestation provider with smccc driver.
> 
> Hi Yeoreum,
> 
> For an RFC I like to see something that tells me why you don't consider
> it ready to merge.  Is it spec isn't finalized, or your have questions?
> 
> If questions I would expect to either see them here, or a statement that
> they are in 'patch X'.
> 
> If you are just being nervous about reception hence RFC then don't be!
> Lots of series evolve a lot after the author first posts them - that's
> the normal process, but it isn't what RFC is meant for.
> 
> Thanks,

This is because of attestation platform from Jiri isn't yet merged.
Though spec is currently 1.0-alp-v4, It's ready to merge.

Thanks.

> 
> > 
> > This patch based on arm64/for-next/smccc-bus and attestation branch [1-3].
> > 
> > To: linux-kernel@vger.kernel.org
> > To: linux-arm-kernel@lists.infradead.org
> > Cc: Lorenzo Pieralisi <lpieralisi@kernel.org>
> > Cc: Catalin Marinas <catalin.marinas@arm.com>
> > Cc: Suzuki Poulose <suzuki.poulose@arm.com>
> > Cc: Steven Price <steven.price@arm.com>
> > Cc: Sami Mujawar <sami.mujawar@arm.com>
> > Cc: "Aneesh Kumar K.V" <aneesh.kumar@kernel.org>
> > Cc: Jiri Pirko <jiri@resnulli.us>
> > Cc: GONG Ruiqi <gongruiqi1@huawei.com>
> > Cc: Jason Gunthorpe <jgg@ziepe.ca>
> > Cc: Mark Brown <broonie@kernel.org>
> > 
> > Link: [0] https://support.arm.com/documentation/den0149/latest
> > Link: [1] https://github.com/jpirko/linux_mlxsw/tree/wip_attestation_all_2
> > Link: [2] https://lore.kernel.org/all/20261113155515.2510194-1-jiri@resnulli.us/
> > Link: [3] https://lore.kernel.org/all/20261113160838.2512652-1-jiri@resnulli.us/
> > ---
> > Changes in RFCv2:
> > - rebase on the attestation infrastructure.
> > - librarise arm_firme.c from firme driver.
> > - add firme attestation provider.
> > - Link to RFCv1: https://lore.kernel.org/r/20261019-firme_interface-v1-0-27895c9cebaa@arm.com
> > 
> > ---
> > Yeoreum Yun (6):
> >       firmware: arm-smccc: introduce match function
> >       firmware: arm_firme: introduce arm_firme
> >       Documentation/ctlv: introduce ctlv-attestation-firme family
> >       ctlv: add auto-generated files for ctlv-attestation-firme
> >       attestation: providers: introduce FIRME attestation provider
> >       selftest: attestation: add firme_attestation_test selftest
> > 
> >  Documentation/ctlv/abi/ctlv-attestation-firme.yaml |   19 +
> >  Documentation/ctlv/abi/families.registry.yaml      |    1 +
> >  Documentation/ctlv/families.yaml                   |    1 +
> >  Documentation/ctlv/generated-files.yaml            |   11 +
> >  .../ctlv/specs/ctlv-attestation-firme.yaml         |   20 +
> >  drivers/attestation/Kconfig                        |    9 +
> >  drivers/attestation/Makefile                       |    5 +
> >  .../generated/ctlv_attestation_firme_gen.c         |   64 +
> >  .../generated/ctlv_attestation_firme_gen.h         |   40 +
> >  drivers/attestation/providers/firme.c              |  292 ++++
> >  drivers/firmware/Kconfig                           |   36 +
> >  drivers/firmware/Makefile                          |    1 +
> >  drivers/firmware/arm_firme.c                       |  275 ++++
> >  drivers/firmware/smccc/bus.c                       |   24 +-
> >  drivers/firmware/smccc/smccc.c                     |    3 +-
> >  include/linux/arm-smccc-bus.h                      |    5 +-
> >  include/linux/arm-smccc.h                          |    1 +
> >  include/linux/arm_firme.h                          |  261 ++++
> >  include/uapi/ctlv/ctlv_attestation_firme_gen.h     |   34 +
> >  include/uapi/ctlv/ctlv_families_gen.h              |    1 +
> >  tools/testing/selftests/attestation/.gitignore     |    1 +
> >  tools/testing/selftests/attestation/Makefile       |   10 +-
> >  .../attestation/ctlv_attestation_firme_user_gen.c  | 1547 ++++++++++++++++++++
> >  .../attestation/ctlv_attestation_firme_user_gen.h  |   47 +
> >  .../selftests/attestation/firme_attestation_test.c |  232 +++
> >  25 files changed, 2928 insertions(+), 12 deletions(-)
> > ---
> > base-commit: 7ff5e548abbc2312431d4eea9ad283347963a6e2
> > change-id: 20260729-firme_interface-75616c45a203
> > 
> > Best regards,
> 

-- 
Sincerely,
Yeoreum Yun

