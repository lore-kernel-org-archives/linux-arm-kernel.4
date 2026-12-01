Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 76628606A31A
	for <linux-arm-kernel@archiver.kernel.org>; Tue,  1 Dec 2026 16:15:38 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=U89h79cD;
	dkim=pass (1024-bit key) header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=foss header.b=Y9eoXRxy
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:In-Reply-To:Content-Type:
	MIME-Version:References:Message-ID:Subject:Cc:To:From:Date:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=ORvUaCFseXClAewX3DbMotyUg77liYxiObFj5HTpeYw=; b=U89h79cDXH/972arO5IA2hIGso
	EyV5C719S5eQxn4F1VOqY/huXhKHe6467/l8gfW1q98weQ0vxYNe3ev2HlBnFSIy/85OOBtxzDdkZ
	UU41abRbr4GaWKEbL7+gq0qRLY0+Hw9QVJ4GN+JgbR+n59jkXJ4h1Bo5ZFpatI5GOxG/A/O67YdOv
	dUK7sZ0QpbXm1hVcLdysDhHNKA/aMd2j9yATJhbmU16BUboqZpFwSpYGe7Hsp8Dp8TW6q0m7rX2m9
	LYA3FqMkUWuPgbxzaHQw2e/kbf2eTc+9aQuTnlz73ZW7TeaoMaBlYJRlmYYPBnfmj0JdL7ZpTdNuz
	gbRJNG/A==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYNxg-00000008Gir-0axD;
	Tue, 01 Dec 2026 13:32:00 +0000
Received: from foss.arm.com ([217.140.110.172])
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYNxZ-00000008Gi0-2Ow9
	for linux-arm-kernel@lists.infradead.org;
	Tue, 01 Dec 2026 13:31:58 +0000
Received: from usa-sjc-imap-foss1.foss.arm.com (unknown [10.121.207.14])
	by usa-sjc-mx-foss1.foss.arm.com (Postfix) with ESMTP id C7D0D152B;
	Tue,  1 Dec 2026 05:31:49 -0800 (PST)
Received: from e129823.arm.com (e129823.arm.com [10.2.213.3])
	by usa-sjc-imap-foss1.foss.arm.com (Postfix) with ESMTPSA id E75943F7D8;
	Tue,  1 Dec 2026 05:31:48 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=simple/simple; d=arm.com; s=foss;
	t=1796131912; bh=790/pNF4rFRU2qhD6Pzb5Psq09kpLF0fWT15zooqBHg=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To:From;
	b=Y9eoXRxyndLlIbOK3SpeJU717f/YHLToVf2Dq4yfGSoefdgCQVFCEgSM9vzdawx4o
	 /Lgwd28MaebqTNHNDbeoLZ6Yml44i9S/z7t+yW0iK09ozkEJdr4FiTWDb/CiO+oSc+
	 LFr7gbZipEnyWLyPAQPJKWR6leraxb8Guc7RBvmE=
Date: Tue, 1 Dec 2026 13:31:46 +0000
From: Yeoreum Yun <yeoreum.yun@arm.com>
To: Jason Gunthorpe <jgg@ziepe.ca>
Cc: Yeoreum Yun <yeoreum.yun@arm.com>,
	"Aneesh Kumar K.V" <aneesh.kumar@kernel.org>,
	linux-arm-kernel@lists.infradead.org, linux-kernel@vger.kernel.org,
	linux-security-module@vger.kernel.org, linux-doc@vger.kernel.org,
	linux-kselftest@vger.kernel.org, linux-acpi@vger.kernel.org,
	acpica-devel@lists.linux.dev,
	Catalin Marinas <catalin.marinas@arm.com>,
	Will Deacon <will@kernel.org>,
	Suzuki Poulose <suzuki.poulose@arm.com>,
	Steven Price <steven.price@arm.com>,
	Sami Mujawar <sami.mujawar@arm.com>, thuth@redhat.com,
	"Rafael J. Wysocki" <rafael@kernel.org>,
	Maciej Wieczor-Retman <maciej.wieczor-retman@intel.com>,
	Pawel Chmielewski <pawel.chmielewski@intel.com>,
	Jiri Pirko <jiri@resnulli.us>, Jonathan Corbet <corbet@lwn.net>,
	Shuah Khan <shuah@kernel.org>, Len Brown <lenb@kernel.org>,
	Shuah Khan <skhan@linuxfoundation.org>,
	Randy Dunlap <rdunlap@infradead.org>,
	Mark Brown <broonie@kernel.org>
Subject: Re: [PATCH RFC v3 7/8] attestation: providers: introduce CCA Guest
 attestation provider
Message-ID: <aw7MQsqblpjwrYhZ@e129823.arm.com>
References: <20261127-arm_cca_mr-v3-0-df3230afce8f@arm.com>
 <20261127-arm_cca_mr-v3-7-df3230afce8f@arm.com>
 <yq5abj755g1o.fsf@kernel.org>
 <aw7HFiB-fgaf69_R@e129823.arm.com>
 <20261201132430.GD1856591@ziepe.ca>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261201132430.GD1856591@ziepe.ca>
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261201_053153_649770_52E448C9 
X-CRM114-Status: GOOD (  15.51  )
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

On Tue, Dec 01, 2026 at 09:24:30AM -0400, Jason Gunthorpe wrote:
> On Tue, Dec 01, 2026 at 01:09:42PM +0000, Yeoreum Yun wrote:
> > > Could you make the above a helper that can be called from
> > > arm-cca-guest.ko instead of making it an SMCCC driver?
> > 
> > So IIUC, Do you want to move the abovce not under driver/attestation
> > but under driver/virt/coco/arm-cca-guest while keep one smccc device?
> 
> He is suggesting to just use function calls instead of creating more
> struct devices, but I rather like your solution and think it works
> better overall..
> 
> But you don't need to do this once my other series lands since you
> will just extend the existing arm guest attestation driver for MR. It
> isn't a new driver.

Yeap. I saw your series. once Jiri's patch and your patch merged.
Let me post next version.

Thanks!

-- 
Sincerely,
Yeoreum Yun

