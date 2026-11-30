Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E1930606A31C
	for <linux-arm-kernel@archiver.kernel.org>; Mon, 30 Nov 2026 07:08:52 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=pQNc0o7/;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=LsuQbpgV
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Type:Cc:To:Subject:
	Message-ID:Date:From:In-Reply-To:References:MIME-Version:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=hItllrAXQEE0X+jJE63Rz98v5ZZXQ69yj58rtm1RYIs=; b=pQNc0o7/Gh/D1hUxmUSAZPJPea
	iSAL46WDfSWAWpmDG5UsNyobyk4DipEjUnNlAMlEFmw++iAyHATRS5doJFYGHpOmFHZIzEwHAGa1B
	naONznQ3SeDLs8APWPCYP9fmDdUTTJ5Z6/ny5IWS+dHpTO2D3GOeGZSoXwND/whGZaS7gSiDANo7W
	Ees/lJWJsBOxexV+/3NG5eIdd3iqvGEde1buH4me9SgxDc+c6ABfDAYXggVJKXiDDa+UWkx41ykCj
	Co+3co+yBMbJmo+Oh0miUkfbi4t8pXyFZR+jTxjzz0T4lR9HlVfUNlHH4FCj86Fngz4s2u6rEhS1+
	hi1vGRGw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xXvVB-00000003VdW-0PS9;
	Mon, 30 Nov 2026 07:08:41 +0000
Received: from out-111.mta1.migadu.com ([2001:41d0:203:375::6f] helo=mta1.migadu.com)
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xXvV6-00000003Vcm-19pu
	for linux-arm-kernel@lists.infradead.org;
	Mon, 30 Nov 2026 07:08:39 +0000
X-Envelope-To: linux-arm-kernel@lists.infradead.org
DKIM-Signature: a=rsa-sha256; bh=xdKyZ9pYV782iiPfY71WYhGPcS5GVLkxhCWBAt6r3aI=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1796022514; v=1; x=1796627314;
 b=LsuQbpgVrQEHCOazUZGQMetmc1s5c2yKBn0Kbctp0F7JRZGd1JvvFl4nXFtVeaB5Q/S2ow3f
 9kli7ri7xsNxFMMpfQCMVTIZSuJcLtkOsVd7QZoG5EU170fqn/Le/tSEuzzlyiB39FW1Zgz4MSh
 ahRsteImF0cq1TtZ+2EEcX58=
X-Envelope-To: linux-arm-kernel@lists.infradead.org
Received: by smtp.migadu.com with ESMTPS id e7de14efee44a459;
	Mon, 30 Nov 2026 07:08:34 +0000
X-Mizu-Trace-ID: e7de14efee44a459
X-Migadu-Flow: FLOW_OUT
Received: by mail-lf1-f47.google.com with SMTP id 2adb3069b0e04-5c344fc3e3aso7438e87.0
        for <linux-arm-kernel@lists.infradead.org>; Sun, 29 Nov 2026 23:08:33 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErFkKsO2/2VC7XsGHsrhOceiFpy49R9Yo6B2YR+xj2Aem4W7tB33dKEhvISlRxc0U6U6vMci+h7Mqu/PZJcHka65@lists.infradead.org
X-Gm-Message-State: APuU4Z+sK54cr++zgdxWhbPjLBx7nWPw5sRuLcHROtIO6YT1zD0pL5hE
	N8isc4uYxkG0tQEVFlk22h5AaRo5uE8LFtRmo329WKDDYaI7sXtixsYGuijHsT2nLG+bARMgfsb
	qi0z3fCKKhv4YjatOYLbThaCH4pEjUCRHIiEjJ2Ct
X-Received: by 2002:a05:6512:1193:b0:5bf:c3e1:532b with SMTP id
 2adb3069b0e04-5c21a1cf468mr954597e87.5.1796022512922; Sun, 29 Nov 2026
 23:08:32 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261128-kvm-arm64-sctlr2-read-v1-1-a72a88a86215@kernel.org>
In-Reply-To: <20261128-kvm-arm64-sctlr2-read-v1-1-a72a88a86215@kernel.org>
From: Fuad Tabba <fuad.tabba@linux.dev>
Date: Mon, 30 Nov 2026 07:07:00 +0000
X-Gmail-Original-Message-ID: <CA+EHjTzx_3Mn3KFpfcQp+qW5D3JbO=wYBFEQYuVMs=m_Ycamvw@mail.gmail.com>
X-Gm-Features: Aa3M54ryx91WOXquUeKLGvZKV0g9NYUQ3ImgT8IQK3MXcM8rhJyzxnO3_y6OtlE
Message-ID: <CA+EHjTzx_3Mn3KFpfcQp+qW5D3JbO=wYBFEQYuVMs=m_Ycamvw@mail.gmail.com>
Subject: Re: [PATCH] KVM: arm64: Handle trapped reads of SCTLR2_EL2
To: Mark Brown <broonie@kernel.org>
Cc: Marc Zyngier <maz@kernel.org>, Oliver Upton <oupton@kernel.org>, Joey Gouly <joey.gouly@arm.com>, 
	Steffen Eiden <seiden@linux.ibm.com>, Suzuki K Poulose <suzuki.poulose@arm.com>, 
	Zenghui Yu <yuzenghui@huawei.com>, Catalin Marinas <catalin.marinas@arm.com>, 
	Will Deacon <will@kernel.org>, Mark Rutland <mark.rutland@arm.com>, Lorenzo Stoakes <ljs@kernel.org>, 
	linux-arm-kernel@lists.infradead.org, kvmarm@lists.linux.dev, 
	stable@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261129_230838_158635_6D6A6B1E 
X-CRM114-Status: GOOD (  14.86  )
X-Spam-Score: -2.1 (--)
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
X-Spam-Status: No, score=-10.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Sat, 28 Nov 2026 at 21:38, Mark Brown <broonie@kernel.org> wrote:
>
> A read of SCTLR2_EL2 from virtual EL2 can trap to the hypervisor for
> local emulation.  The descriptor for it uses access_vm_reg(), which
> is intended to handle writes trapped by HCR_EL2.TVM and calls BUG_ON()
> for a read.
>
> Use access_rw() for SCTLR2_EL2, as is done for SCTLR_EL2, which provides
> a straightforward read path.  For the write path this drops the use of
> kvm_toggle_cache() which checks if cache flushes or disabling of
> HCR_EL2.TVM are required.  The cache state is not managed in SCTLR2_EL2
> so a write to it cannot trigger a flush.  If the caches were already on
> we would delay disabling HCR_EL2.TVM.  Since SCTLR2_EL2 should only be
> present on systems with FEAT_S2FWB this should not occur, but in any
> case it would be a performance rather than correctness issue.
>
> Fixes: 81fbef164766 ("KVM: arm64: Wire up SCTLR2_ELx sysreg descriptors")
> Signed-off-by: Mark Brown <broonie@kernel.org>
> Cc: stable@vger.kernel.org


Tested-by: Fuad Tabba <fuad.tabba@linux.dev>
Reviewed-by: Fuad Tabba <fuad.tabba@linux.dev>

Cheers,
/fuad

