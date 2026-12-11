Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0BD29606A31A
	for <linux-arm-kernel@archiver.kernel.org>; Fri, 11 Dec 2026 20:53:21 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=LplV3ZFS;
	dkim=pass (1024-bit key) header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=foss header.b=MdF5W5+w
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:In-Reply-To:Content-Type:
	MIME-Version:References:Message-ID:Subject:Cc:To:From:Date:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=dlfN7NfMhgD4R+7wHX3+DNq9K7coOEqZkFrdc/WUXBM=; b=LplV3ZFSUxHy+/dXUFSnAYjGjF
	19INxFwORsjMlwmgNiTuyuJrsdCSx5c6DAUVQjjetGwzm6zQlmpI5YX6jhyqm1h7jMrNHKuEUt8ws
	rXluXL7mSCX6sNJdP5vZgYDVXOLVvOiXNbqN6JIgkvnOzBvfsOcZ3pQNpPMcuMsVgCoiAvJ6AB0Fg
	8/fLNjrZb6/NnbuQRGQ9gtfPdL+EP+EIYxiVAB8pVRE9L3wvE+lCAXIIVkIEOb4+6lo3QSnzBB7cW
	ZZBfXUaxY1hkldatcU0ypcdV6Ozmfx5gqLGERRHofWDWFTrCnyFkR3Dox2ipA/1Tw56Hjibpfx/Fz
	AVNLQj6A==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xc7cB-00000001yYo-0OmF;
	Fri, 11 Dec 2026 20:53:15 +0000
Received: from foss.arm.com ([217.140.110.172])
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xc7c6-00000001yXq-2t4H
	for linux-arm-kernel@lists.infradead.org;
	Fri, 11 Dec 2026 20:53:13 +0000
Received: from usa-sjc-imap-foss1.foss.arm.com (unknown [10.121.207.14])
	by usa-sjc-mx-foss1.foss.arm.com (Postfix) with ESMTP id EAE0B1476;
	Fri, 11 Dec 2026 12:53:06 -0800 (PST)
Received: from localhost (unknown [10.2.196.114])
	by usa-sjc-imap-foss1.foss.arm.com (Postfix) with ESMTPSA id 4D2E13F632;
	Fri, 11 Dec 2026 12:53:09 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=simple/simple; d=arm.com; s=foss;
	t=1797022389; bh=LRqI4/9ciNqvf9gYPemJThJsMKmFoTpiIVboXRqXeHQ=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To:From;
	b=MdF5W5+wnAQx8Q7N7KI5XlReJHZJ46jyZrZiBZKnCC7iOIMjk8MDBV10R6HS0CmyF
	 PKUeBJsf6iauA2sDHTIUeOQ40F7THkDnzkfqQq9pYYM/yavOBBN6urPeBJVZ2FXfDy
	 R/pfnBvzwwxnVGOzipmCfgGMphQkQZlABLwDC/Tg=
Date: Fri, 11 Dec 2026 20:53:07 +0000
From: Leo Yan <leo.yan@arm.com>
To: Will McVicker <willmcvicker@google.com>
Cc: Catalin Marinas <catalin.marinas@arm.com>,
	Will Deacon <will@kernel.org>, Mark Rutland <mark.rutland@arm.com>,
	Jonathan Corbet <corbet@lwn.net>,
	Shuah Khan <skhan@linuxfoundation.org>,
	Randy Dunlap <rdunlap@infradead.org>, kernel-team@android.com,
	linux-arm-kernel@lists.infradead.org, linux-doc@vger.kernel.org,
	linux-perf-users@vger.kernel.org
Subject: Re: [PATCH v1] arm64: errata: Work around Cortex-A520 STALL_BACKEND
 PMU erratum 3006395
Message-ID: <20261211205307.GG7232@e132581.arm.com>
References: <20261210214539.127240-1-willmcvicker@google.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261210214539.127240-1-willmcvicker@google.com>
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261211_125311_267315_F385B6C5 
X-CRM114-Status: GOOD (  11.58  )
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
X-Spam-Status: No, score=-6.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Thu, Dec 10, 2026 at 01:45:36PM -0800, Will McVicker wrote:

> Erratum 3006395 is a Category C erratum affecting 17 PMU events on
> Cortex-A520 r0p0 and r0p1 (fixed in r0p2). This workaround only addresses
> STALL_BACKEND (0x0024), which is the only affected event mapped to a
> generic perf hardware event (PERF_COUNT_HW_STALLED_CYCLES_BACKEND) and
> the only one with an available software workaround.
> 
> Hardware testing on affected Cortex-A520 r0p1 silicon confirms that
> enabling an event in 0x003A..0x003F in PMCNTENSET_EL0 ungates
> STALL_BACKEND regardless of its PMEVTYPERn EL filter bits, including when
> all exception levels are excluded.

A nonzero STALL_BACKEND count can still be too high or too low. For the
consistent counts, the doc [1] recommends enabling STALL_SLOT_BACKEND
(r3d) and at least one other backend-stall event, such as
STALL_BACKEND_MEM (r4005).

> Register ARM64_ERRATUM_3006395 / ARM64_WORKAROUND_3006395 through the
> arm64 cpu_errata framework (matching Cortex-A520 r0p0-r0p1) and work
> around the erratum in arm_pmuv3:

Would event group meet your needs?

  perf stat   -e '{stalled-cycles-backend,r3d,r4005}'   -- run_test
  perf record -e '{stalled-cycles-backend,r3d,r4005}:S' -- run_test
                                           `    ` STALL_BACKEND_MEM
                                            ` STALL_SLOT_BACKEND

If so, I'd have the driver warn once that counts may be inaccurate when
hit erratum 3006395. Driver could continue counting, so allows the
tooling to choose the companion events for STALL_BACKEND.

I'll leave the decision on a kernel workaround to the maintainers.

Thanks,
Leo

[1] https://support.arm.com/documentation/SDEN-2444153/0000/Errata-descriptions/Category-C/3006395-PMU-Events-might-be-inaccurate

