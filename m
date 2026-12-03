Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4A6A6606A32C
	for <linux-arm-kernel@archiver.kernel.org>; Thu,  3 Dec 2026 21:54:32 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=vsvtX4mj;
	dkim=pass (1024-bit key, unprotected) header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=foss header.b=c1mydFs2
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:In-Reply-To:Content-Type:
	MIME-Version:References:Message-ID:Subject:Cc:To:From:Date:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=58JTWhLnATXUTfdHK69VxKlgb3YRZxu5VmRTCTmAwoc=; b=vsvtX4mjE3f/22Gj81nPmE7105
	rKSu2MAQCJUHoKu5NpOeX3Ji6mWl6zhJRJ+SKIeNpaISUQw0S4N+LWgnuxPzblkQ+HJ51/Ku/8dAz
	DVjCfpUfU8KABcVd8Oz6Adtg5mO2k94XMfcL7eoT+XfGcBmCr5ZkFc9lrbc5NM4Pumqb1oKfk3nom
	5MqRHMgq1uvCTwcYOTYCYtbbyf5UxlrsogbnAsCDNRMBZ/v8lLGB5NnwEpg6xajtyYMIKUv52kAzO
	9Lyc1wH4OEbmV/SsiL5Jv7UozJmzWAmH2kxWvgsce4VyMqaenX9XwdsaISwgTsONo6U1UQ6aNXII9
	OTZ38euQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZCjc-0000000Fqrq-0iad;
	Thu, 03 Dec 2026 19:44:52 +0000
Received: from foss.arm.com ([217.140.110.172])
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZCjX-0000000Fqr5-3GHF
	for linux-arm-kernel@lists.infradead.org;
	Thu, 03 Dec 2026 19:44:50 +0000
Received: from usa-sjc-imap-foss1.foss.arm.com (unknown [10.121.207.14])
	by usa-sjc-mx-foss1.foss.arm.com (Postfix) with ESMTP id 65B57497;
	Thu,  3 Dec 2026 11:44:43 -0800 (PST)
Received: from e129823.arm.com (e129823.arm.com [10.2.213.3])
	by usa-sjc-imap-foss1.foss.arm.com (Postfix) with ESMTPSA id 4A8343F632;
	Thu,  3 Dec 2026 11:44:41 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=simple/simple; d=arm.com; s=foss;
	t=1796327086; bh=H9YDRzaNBrTduyx9AzTer/2HdB9kC95Of207Wu+p5PE=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To:From;
	b=c1mydFs2cWYlvmbJBuPnbzt5Ju86p6PIX55fJldqiURUp3Xatcj+nYzOh4UGX+HIi
	 xLfmBnyHGwfWT6YjYmhpAwHY4YA5F8VKxYB6MTCuKTEQOEWQ+PK3oSOC2uBJ39Ic+Y
	 Pt0RShvw9I4i5ZLJE3joPUnE+O8bzYavPqXjFh1M=
Date: Thu, 3 Dec 2026 19:44:36 +0000
From: Yeoreum Yun <yeoreum.yun@arm.com>
To: Jonathan Cameron <jonathan.cameron@oss.qualcomm.com>
Cc: Jason Gunthorpe <jgg@ziepe.ca>, Yeoreum Yun <yeoreum.yun@arm.com>,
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
Message-ID: <axHGpNx_s8eLq_hr@e129823.arm.com>
References: <20261127-firme_interface-v2-0-ab88b2d0b4e0@arm.com>
 <20261202141657.000002ba@oss.qualcomm.com>
 <20261203154132.GC1074888@ziepe.ca>
 <axGeN1E1N0IpthrK@e129823.arm.com>
 <20261203180347.GG1074888@ziepe.ca>
 <20261203104800.00005972@oss.qualcomm.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261203104800.00005972@oss.qualcomm.com>
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261203_114447_901809_22D501C6 
X-CRM114-Status: GOOD (  30.49  )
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

On Thu, Dec 03, 2026 at 10:48:00AM -0800, Jonathan Cameron wrote:
> On Thu, 3 Dec 2026 14:03:47 -0400
> Jason Gunthorpe <jgg@ziepe.ca> wrote:
> 
> > On Thu, Dec 03, 2026 at 04:52:07PM +0000, Yeoreum Yun wrote:
> > > On Thu, Dec 03, 2026 at 11:41:32AM -0400, Jason Gunthorpe wrote:  
> > > > On Wed, Dec 02, 2026 at 02:16:57PM -0800, Jonathan Cameron wrote:  
> > > > >   
> > > > > > This RFC patch series introduces the arm_firme, which provides
> > > > > > the common APIs used to firme service driver implementation.
> > > > > > each firme service driver would be implmented based on the smccc-bus
> > > > > > with common APIs and add firme attestation provider with smccc driver.  
> > > > > 
> > > > > Hi Yeoreum,
> > > > > 
> > > > > For an RFC I like to see something that tells me why you don't consider
> > > > > it ready to merge.  Is it spec isn't finalized, or your have questions?  
> > > > 
> > > > I though the spec was still alpha? I know we are still having
> > > > conversations about what should be written in it..  
> > > 
> > > Yes spec is still 1.0 alpha 4, But I think it wouldn't prevent this
> > > series from being merged?  
> > 
> > Given ARM doesn't put any decent way to negotiate ABIs, it cannot be
> > merged until ARM commits that the ABI is stable.
> > 
> > Even beta without that commitment is not enough to merge it.
> > 
> 
> I was assuming this was where we were having looked at the spec.
> Yeoreum, make sure next version has that as first sentence of the
> cover letter. Something like
> 
> "RFC because the specification is currently at alpha and subject
> to change."
> 
> There is a lot of stuff going on in the attestation space so fair
> to let people know what the status of each component is so everyone can
> focus on the right bits! 
> 
> That's not to say you can't flesh out the rest of what is defined
> in the spec whilst keeping it RFC and those who want to ensure quick
> progress can both ask Arm spec folk to hurry up and keep reviewing your
> code so it is as ready as possible when all the ducks line up.

See. Thanks!

-- 
Sincerely,
Yeoreum Yun

