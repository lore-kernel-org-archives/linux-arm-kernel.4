Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 42644606A31D
	for <linux-arm-kernel@archiver.kernel.org>; Mon, 14 Dec 2026 13:34:24 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=Y4CuBI08;
	dkim=pass (1024-bit key) header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=foss header.b=RMy3Qqif
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:In-Reply-To:Content-Type:
	MIME-Version:References:Message-ID:Subject:Cc:To:From:Date:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=rlCalsHXF2lkItaJaok9aivUHqZ5+oER8B5htSHU27Y=; b=Y4CuBI080aCS8tjdVXqQdGgyja
	4W7Ul3KU3kC8SmrHhuOEciUdCYvhJ4vzbeJSW6HTckPkSr5qkUvO20eB81nPdGK3iXJvL9LHK94zU
	WRX6Oej0uJZU7xOdM8H8AMl51feDFcUXXZ//LU2c5tqW6OSU+ckMGxcMNUaw0hIuncjc6Cga+9Jag
	NN/j+YSL1r/Ony8KKl16EF92syoK5BG1qD3+tFYb9OaJ9UB0Qaj9aes5901Zz5CX7xpZ7ZO/+gv6T
	xx4hRY1A0gx6F/lSfDl5XRDWjqCTGst3AFDFFBsCZVw3fBoov4JPo8hVUpyDEGO26f8cSw5MnaHSH
	kYAsHlTQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xd6C2-00000007gjA-1S9x;
	Mon, 14 Dec 2026 13:34:18 +0000
Received: from foss.arm.com ([217.140.110.172])
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xd6Bz-00000007giC-1fvv
	for linux-arm-kernel@lists.infradead.org;
	Mon, 14 Dec 2026 13:34:16 +0000
Received: from usa-sjc-imap-foss1.foss.arm.com (unknown [10.121.207.14])
	by usa-sjc-mx-foss1.foss.arm.com (Postfix) with ESMTP id C2360143D;
	Mon, 14 Dec 2026 05:34:11 -0800 (PST)
Received: from e129823.arm.com (e129823.arm.com [10.2.213.3])
	by usa-sjc-imap-foss1.foss.arm.com (Postfix) with ESMTPSA id 42A733F632;
	Mon, 14 Dec 2026 05:34:12 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=simple/simple; d=arm.com; s=foss;
	t=1797255254; bh=Dvp5/EtXBLSklRLaMLJ99IXSWFaJN+jkLtNyBJcnKpw=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To:From;
	b=RMy3QqifYGlkJ/P/M5WboLAgPWkroBV2ArJeBolKyaY35A1lM4Y5XH+jyA/6JU1wu
	 qnJ9rHk89qn20F+qe/1EG2hk5mCu0/r3oDKgXMrU5Qdq70anAT7EKuEokZuquhqGPA
	 liAfQDg8ive/mt+4dDUCU2fLgyQIX+mn+yLyX+hI=
Date: Mon, 14 Dec 2026 13:34:09 +0000
From: Yeoreum Yun <yeoreum.yun@arm.com>
To: Jason Gunthorpe <jgg@ziepe.ca>
Cc: Yeoreum Yun <yeoreum.yun@arm.com>,
	Jonathan Cameron <jonathan.cameron@oss.qualcomm.com>,
	linux-kernel@vger.kernel.org, linux-arm-kernel@lists.infradead.org,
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
Message-ID: <ax_wUR7a-oLJcPoX@e129823.arm.com>
References: <20261127-firme_interface-v2-0-ab88b2d0b4e0@arm.com>
 <20261202141657.000002ba@oss.qualcomm.com>
 <20261203154132.GC1074888@ziepe.ca>
 <axGeN1E1N0IpthrK@e129823.arm.com>
 <20261203180347.GG1074888@ziepe.ca>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261203180347.GG1074888@ziepe.ca>
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261214_053415_475007_34812637 
X-CRM114-Status: GOOD (  22.56  )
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
X-Spam-Status: No, score=-7.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Thu, Dec 03, 2026 at 02:03:47PM -0400, Jason Gunthorpe wrote:
> On Thu, Dec 03, 2026 at 04:52:07PM +0000, Yeoreum Yun wrote:
> > On Thu, Dec 03, 2026 at 11:41:32AM -0400, Jason Gunthorpe wrote:
> > > On Wed, Dec 02, 2026 at 02:16:57PM -0800, Jonathan Cameron wrote:
> > > > 
> > > > > This RFC patch series introduces the arm_firme, which provides
> > > > > the common APIs used to firme service driver implementation.
> > > > > each firme service driver would be implmented based on the smccc-bus
> > > > > with common APIs and add firme attestation provider with smccc driver.
> > > > 
> > > > Hi Yeoreum,
> > > > 
> > > > For an RFC I like to see something that tells me why you don't consider
> > > > it ready to merge.  Is it spec isn't finalized, or your have questions?
> > > 
> > > I though the spec was still alpha? I know we are still having
> > > conversations about what should be written in it..
> > 
> > Yes spec is still 1.0 alpha 4, But I think it wouldn't prevent this
> > series from being merged?
> 
> Given ARM doesn't put any decent way to negotiate ABIs, it cannot be
> merged until ARM commits that the ABI is stable.
> 
> Even beta without that commitment is not enough to merge it.

The release notes for version 1.0 ALP4 explicitly state that the Base, GM,
IDE Key, and Attestation service ABIs are at BETA status.

This guarantee these ABIs will not change.

Therefore, ABI stability should not prevent merging the FIRME driver
based on the 1.0 ALP4 specification.

I'll clarify this in the cover-letter next.

Thanks!

-- 
Sincerely,
Yeoreum Yun

