Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6EA0A606A31F
	for <linux-arm-kernel@archiver.kernel.org>; Sun,  6 Dec 2026 14:42:29 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=mnf5rbd9;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=oHALiAL6
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Type:Cc:To:Subject:
	Message-ID:Date:From:In-Reply-To:References:MIME-Version:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=jSnd4SKjfpiAufpNi2F9PswTY068UpBY1DA8Fs0AZuw=; b=mnf5rbd9Zx5Db+PAyYK3CztVXU
	7ngGKUX5jqvNCW5mF+xmtFNq3XMMvaJ2uiIfi1pv9TBr1AOWaLkMdCMtw9ANDPDe4VVHrnw5AMkFa
	EEN4irNC6vAN8uvG/W68s3eyErIS6PU/8yUFGbquWCWYk8UlD97JARzXbXLS4DJFyG58aTg/MIxtV
	raA5oavMms869O66h7ZrKdovLOs4pzF1/SaktMUEdzx0SLiY45Z4GkYZ97Jl+IrEUjWwFUWIx32tz
	p0gWa10TT3mbHGEeDec/PFRlFMGvuO0OUJbmdogC/QTeHhUdFisXnqema+vteCZEbmHxnN2Ibjjqq
	JMeS9yvw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xaDRX-00000003g20-1ckP;
	Sun, 06 Dec 2026 14:42:23 +0000
Received: from out-217.mta1.migadu.com ([2001:41d0:203:375::d9] helo=mta1.migadu.com)
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xaDRU-00000003g1F-2aPf
	for linux-arm-kernel@lists.infradead.org;
	Sun, 06 Dec 2026 14:42:22 +0000
X-Envelope-To: linux-arm-kernel@lists.infradead.org
DKIM-Signature: a=rsa-sha256; bh=jSnd4SKjfpiAufpNi2F9PswTY068UpBY1DA8Fs0AZuw=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1796568138; v=1; x=1797172938;
 b=oHALiAL6GzrYTq0rOOIK8qN7SVN7ysiY1sblFdRN5kQVMJqIo8zlvgZkDAsE6NUScMruh24H
 sCxDy1i3HXcqTKut4QQqZFsBWO7vuVMu6TYOciSUW5qd0+XUOkBS/j5j1Jc6CD6bMcAHa9XiWwH
 9YtYU7kLs13mMRQkmmmGwVwM=
X-Envelope-To: linux-arm-kernel@lists.infradead.org
Received: by smtp.migadu.com with ESMTPS id 0697210bcf6fa9e6;
	Sun, 06 Dec 2026 14:42:17 +0000
X-Mizu-Trace-ID: 0697210bcf6fa9e6
X-Migadu-Flow: FLOW_OUT
Received: by mail-lf1-f49.google.com with SMTP id 2adb3069b0e04-5c390766295so2654e87.1
        for <linux-arm-kernel@lists.infradead.org>; Sun, 06 Dec 2026 06:42:13 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErH+g6Wwi5jJkViDbo76w7rxnWnPkkSbx9mZ63ljuaGKFe0RaBm2bdjJISI9MuLxPjHcuQvkut72WTOFjXRm+EAz@lists.infradead.org
X-Gm-Message-State: AB4q+uGCLKURYCr7arbgo+VKu6Rd8zpd/c3XfaYNrEbGpD6hrIYeEZqG
	R1vSOg9k87nxKXZRCVcRTRY2xKGN4jQN9tfPqPEPvr5XozoHct6zoD/v1p5bC+qKI4JQ14unBi+
	B9or6WhUEH5JXbbUxaxzEFrykt3y4uvHlgIp0rp35
X-Received: by 2002:a05:6512:15a2:b0:5c3:9e8a:9619 with SMTP id
 2adb3069b0e04-5c39e8a9918mr4489e87.33.1796568131038; Sun, 06 Dec 2026
 06:42:11 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261204091225.775137-1-sesame_h@qq.com> <tencent_D220D7CF2E1652BC42B9CA0D60E9DD43C908@qq.com>
In-Reply-To: <tencent_D220D7CF2E1652BC42B9CA0D60E9DD43C908@qq.com>
From: Fuad Tabba <fuad.tabba@linux.dev>
Date: Sun, 6 Dec 2026 14:41:34 +0000
X-Gmail-Original-Message-ID: <CA+EHjTxa8D_iBj1+zPdkUgMioKTdnmoVis8bzrf6_kP=Y+xjiw@mail.gmail.com>
X-Gm-Features: Aa3M54qVv2_ww_UW3VkmlDf3fq40yZSaUk94TdV3EjMyRenu7exDcO1CobNwEDc
Message-ID: <CA+EHjTxa8D_iBj1+zPdkUgMioKTdnmoVis8bzrf6_kP=Y+xjiw@mail.gmail.com>
Subject: Re: [PATCH 1/2] KVM: arm64: Trap RAS error records whenever the host
 has RAS
To: Minhang Zhang <sesame_h@qq.com>
Cc: Marc Zyngier <maz@kernel.org>, Oliver Upton <oupton@kernel.org>, Joey Gouly <joey.gouly@arm.com>, 
	Steffen Eiden <seiden@linux.ibm.com>, Suzuki K Poulose <suzuki.poulose@arm.com>, 
	Zenghui Yu <yuzenghui@huawei.com>, Catalin Marinas <catalin.marinas@arm.com>, 
	Will Deacon <will@kernel.org>, Mark Rutland <mark.rutland@arm.com>, 
	Cornelia Huck <cohuck@redhat.com>, Christoffer Dall <christoffer.dall@linaro.org>, 
	Dongjiu Geng <gengdongjiu@huawei.com>, James Morse <james.morse@arm.com>, 
	Ben Horgan <ben.horgan@arm.com>, linux-arm-kernel@lists.infradead.org, 
	kvmarm@lists.linux.dev, Minhang Zhang <zhangminhang@kylinos.cn>, stable@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261206_064220_875933_180BEF79 
X-CRM114-Status: UNSURE (   6.81  )
X-CRM114-Notice: Please train this message.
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
X-Spam-Status: No, score=-6.2 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Minhang,

On Fri, 04 Dec 2026 09:12:24 +0000, Minhang Zhang <sesame_h@qq.com> wrote:
[...]
> That capability is only registered when CONFIG_ARM64_RAS_EXTN is enabled.
> On a RAS-capable host built without this option, accesses can reach the
> physical error record registers instead of KVM's emulation.

Can you please fix the VDISR_EL2 save and restore as well, in a separate
patch? It's also keyed on ARM64_HAS_RAS_EXTN. With HCR_EL2.AMO set,
guest accesses to DISR_EL1 are redirected to VDISR_EL2, so a vCPU can
read what a vCPU of another VM wrote.

Cheers,
/fuad

