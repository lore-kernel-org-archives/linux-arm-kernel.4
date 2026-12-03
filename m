Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C4C02606A322
	for <linux-arm-kernel@archiver.kernel.org>; Thu,  3 Dec 2026 16:52:22 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=otWY8X9t;
	dkim=pass (1024-bit key) header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=foss header.b=E5zzZnB0
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:In-Reply-To:Content-Type:
	MIME-Version:References:Message-ID:Subject:Cc:To:From:Date:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=jLhlbq3AOF3aDaj6APaksTCLBEpQgGVP6UmzknpBoJ4=; b=otWY8X9teo9XhC1AoJ1oraCxj6
	qVr+Y4dbYOMjicFmBTbq6UbyfwUg4pgYfgj5MUzzpiNj+beBY2nE+CZz6bugrPnoyFGueTw26lfcH
	AXUnL439KpvIw/jgAJUdKyA+fEGzgHojQwkHE7Ank+pZX3h2tKqi979eYYPHN/rHQMpO5m6+r5p63
	c/tUjKsmV8i3EkvDYwoTZdsnkmcDq3tdLj4LiuzfcGcATqtcZvjykINEz9edXAh00lGTVYWWCQ87J
	hH9m1htKhpdcy+uyhB9547grXXa6ztdMp7VamE4p2k6Hke2eZwjw8MIcKdPIFmv5q7CjZ47+6hTtc
	HZCGfsCQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZA2a-0000000FKsB-0amM;
	Thu, 03 Dec 2026 16:52:16 +0000
Received: from foss.arm.com ([217.140.110.172])
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZA2X-0000000FKrV-1fLC
	for linux-arm-kernel@lists.infradead.org;
	Thu, 03 Dec 2026 16:52:14 +0000
Received: from usa-sjc-imap-foss1.foss.arm.com (unknown [10.121.207.14])
	by usa-sjc-mx-foss1.foss.arm.com (Postfix) with ESMTP id 32F0A14BF;
	Thu,  3 Dec 2026 08:52:09 -0800 (PST)
Received: from e129823.arm.com (e129823.arm.com [10.2.213.3])
	by usa-sjc-imap-foss1.foss.arm.com (Postfix) with ESMTPSA id 05ECA3F86F;
	Thu,  3 Dec 2026 08:52:09 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=simple/simple; d=arm.com; s=foss;
	t=1796316732; bh=BaqSQpfsRJi1QwQ8FEvZhNCbY674FsWPH5RgnJpIDTU=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To:From;
	b=E5zzZnB0e69DUNScwL2DdJunVBPOlF75HGeMY1K2Y19PEZ3sm4LXw+uSu8r2PWp1I
	 3HgE7b2IG0WbLHQoczSGAnTP8Bd+iPKuVrDfrZVW4B7MhECuGgZ0FEkpN/8IvmofKH
	 hdpo+/XQSv44cNkSN7r12twTVdgT8rY4EfB3WbBg=
Date: Thu, 3 Dec 2026 16:52:07 +0000
From: Yeoreum Yun <yeoreum.yun@arm.com>
To: Jason Gunthorpe <jgg@ziepe.ca>
Cc: Jonathan Cameron <jonathan.cameron@oss.qualcomm.com>,
	Yeoreum Yun <yeoreum.yun@arm.com>, linux-kernel@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	Lorenzo Pieralisi <lpieralisi@kernel.org>,
	Catalin Marinas <catalin.marinas@arm.com>,
	Suzuki Poulose <suzuki.poulose@arm.com>,
	Steven Price <steven.price@arm.com>,
	Sami Mujawar <sami.mujawar@arm.com>,
	"Aneesh Kumar K.V" <aneesh.kumar@kernel.org>,
	Jiri Pirko <jiri@resnulli.us>, GONG Ruiqi <gongruiqi1@huawei.com>,
	Mark Brown <broonie@kernel.org>
Subject: Re: [PATCH RFC v2 0/6] firmware: arm_firme: introduce FIRME support
 for host attestation
Message-ID: <axGeN1E1N0IpthrK@e129823.arm.com>
References: <20261127-firme_interface-v2-0-ab88b2d0b4e0@arm.com>
 <20261202141657.000002ba@oss.qualcomm.com>
 <20261203154132.GC1074888@ziepe.ca>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261203154132.GC1074888@ziepe.ca>
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261203_085213_501287_6A13FA17 
X-CRM114-Status: GOOD (  17.77  )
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
X-Spam-Status: No, score=-5.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Thu, Dec 03, 2026 at 11:41:32AM -0400, Jason Gunthorpe wrote:
> On Wed, Dec 02, 2026 at 02:16:57PM -0800, Jonathan Cameron wrote:
> > 
> > > This RFC patch series introduces the arm_firme, which provides
> > > the common APIs used to firme service driver implementation.
> > > each firme service driver would be implmented based on the smccc-bus
> > > with common APIs and add firme attestation provider with smccc driver.
> > 
> > Hi Yeoreum,
> > 
> > For an RFC I like to see something that tells me why you don't consider
> > it ready to merge.  Is it spec isn't finalized, or your have questions?
> 
> I though the spec was still alpha? I know we are still having
> conversations about what should be written in it..

Yes spec is still 1.0 alpha 4, But I think it wouldn't prevent this
series from being merged?

-- 
Sincerely,
Yeoreum Yun

