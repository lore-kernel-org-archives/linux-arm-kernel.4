Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D42BB606A697
	for <linux-arm-kernel@archiver.kernel.org>; Fri, 25 Dec 2026 19:18:39 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=kJC/7iqO;
	dkim=pass (1024-bit key) header.d=chrisdown.name header.i=@chrisdown.name header.a=rsa-sha256 header.s=google header.b=ctuf3S/D
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:In-Reply-To:Content-Type:
	MIME-Version:References:Message-ID:Subject:Cc:To:From:Date:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=OPf/b/287zdqpl+FR2AMLxUQQqTnVNKsr6W61NuuGQQ=; b=kJC/7iqOnukitBE82y+/rDENc2
	2l7L1GcErAtf731Zq6x6izA2SKX1yI54C6+KAmA4PIeJOoyvmVzXAyEn26N+Xk0TweWM+ZA+b35DO
	luBTgMDQ8uNpi7KbmxXhJ5Nef4qF8nD22Bf6x1Wfc0jsY8TdYhR5zs+VwBkcePTCFLNK2H7cFMu5b
	PyU8S0xpnMtlwuidz8oziPt96gP4ECF31RECASErJW/CIryLmbBbYQpQQjsGIERf38+r3WOiaW+N8
	4AfzXCOyANS1CiayxVddaTfmSLaGCRNiAi0CtQKSrtjg3ha2T0O3JjKqfYc9ffdFJFsWm6xbAwhz9
	fOEDXvWQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xhAoD-0000000Ghbf-3AGE;
	Fri, 25 Dec 2026 19:18:33 +0000
Received: from mail-wm1-x32e.google.com ([2a00:1450:4864:20::32e])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xhAns-0000000GhWA-0KfA
	for linux-arm-kernel@lists.infradead.org;
	Fri, 25 Dec 2026 19:18:18 +0000
Received: by mail-wm1-x32e.google.com with SMTP id 5b1f17b1804b1-4bc2a925194so30351585e9.3
        for <linux-arm-kernel@lists.infradead.org>; Fri, 25 Dec 2026 11:18:11 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=chrisdown.name; s=google; t=1798226290; x=1798831090; darn=lists.infradead.org;
        h=user-agent:in-reply-to:content-disposition:content-type
         :mime-version:references:message-id:subject:cc:to:from:date:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=OPf/b/287zdqpl+FR2AMLxUQQqTnVNKsr6W61NuuGQQ=;
        b=ctuf3S/D2IWCSiRx71j1bv3Kg/nvsdTw+UV4QS59LxwjQshyKZi0erpIoWRM9P/eU3
         S1EHWdu82tKhXyBv7mzpiSPfx/VAh1y2Qbt6pm9tOSIBf3Y6GMFlFOHFVEiSysJOAY+g
         I/2NnAsTqkG+dKz18Wojtmred0B522ScwYPXc=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798226290; x=1798831090;
        h=user-agent:in-reply-to:content-disposition:content-type
         :mime-version:references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=OPf/b/287zdqpl+FR2AMLxUQQqTnVNKsr6W61NuuGQQ=;
        b=xgteJnECiDKeXu7/8dDQy3TB30khNAlpSp8wg3+jjAPMOONNSv+dSnR8QUtuFJKYfK
         l87pzEjYjjftfOT0ednI94xZASGVAGRH1e1odZBIMZmApIyNTckUiRaEw4L19B2wX8P/
         Jx3deymeC4ct92HUcYYN4fRc3bdvoRiNzl/RgNQHcwaVQZ3u/p7e+gg6fRHpQobi2Hq5
         UksDNCcLca1KqtsEeKif0HhNPvis7pHQjZCZ1u8WogmUc7dxK9eN0URT3hf3WpXtAoN7
         aKXzFlqVZoXsR0W8iZ0MsuGbcu6O9Ur0AHusiGK3UgZTFkKf5WVVuoXYxQpsCLtJkc4A
         XPCw==
X-Forwarded-Encrypted: i=1; AL+hErGzt7sJGvgV4nX25Ilusm0ZOsr5KGf3tXFg5dlMpZDj2LUm5LY16IQ+XXRv/R/mNH1u8/7c55ZmaZGL39izgk4S@lists.infradead.org
X-Gm-Message-State: AB4q+uEcFt7FPFVOk631sOk7xmZgsMRS7QtxFFE9U+RpQC+JEQghdXVY
	3BPd0W57qa4+fZynz98K/5o4ijIm7FeWs/Oo2j8/auZenTjp0fcOn1w4kL5gxQQERPY=
X-Gm-Gg: AZFdTZfzx7zzZJI+faWSyKOxfC08bZBXF0uqRLfPhDbeAzu1FmBgoZKQTFh11/Bz2lK
	r2eLNbtzHK71z8AEJwe3o4LrEWZwXIRGNHdJDCEleHyLTe9PsVn8cbeeRwEy8oNZ2xRO/rWg9Q0
	HNdrBRQslKzpvo4uIJidOKyAV1KCeW13il2IHf08//YvQU20iltnUBK2/ZOOFcxPieCp0h5Oeql
	aCw/lfy4mzxSzjVH379qcHoGo+CuyM3MwBGwaBzb38Nm/aAQKIQIU5DLGmm7NFOrp2bOpnEyI7D
	e6rVIASuu1QeiSFYoUPTHdInSuxWFn1eR6vA9FD2iaH0Fh85z5GiGtC4p0OSug7jYoymCRMAI4L
	R9HXZAEkcf91mUGT9GnCjn8e6AB1TjXHv+4+6JbwwrohcegRrHoiGy0zfXvWuMOoUbvlNZIdyLP
	gQ46BDHbXnB3CkDLfnNCfvsp45zZCCn1YsaCEf+gr/mVtW65tCOWLQDuuhjbCgvwHFp8B2226hZ
	5HKMvGPO9sNKKhaAb65M2o+Yuja34wX07k/8NxwI4G88neZzFSGMzsERs7o0p8Fv326Gy4XITn5
	ZT/0z8cVHbtplZVEgbTop/soMRXqrt8iQ0ov53UM+fM6MU2ArXHStHFuQgvtFTbc63M5sdFpg1n
	OASrlVfdc248VL8q1DDEJwK9mhGwDw3U1jmXZyZljJd7BXHtWuONS8BaLdgl6iF/HDrbDAloPiF
	iikNmWsp390hHbQ4goOxAiumOObF0sddLAV+iW0mL2i3rxXl37ZaCilpbF3sYJn8Oiq+aMfCM80
	wScuing
X-Received: by 2002:a05:600d:8:b0:4bd:8751:8a59 with SMTP id 5b1f17b1804b1-4bdcf8ab6b1mr149024795e9.18.1798226290004;
        Fri, 25 Dec 2026 11:18:10 -0800 (PST)
Received: from chrisdown.name ([2600:1900:0:4a00::])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdccbcc642sm263221075e9.0.2026.12.25.11.18.08
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 25 Dec 2026 11:18:09 -0800 (PST)
Date: Fri, 25 Dec 2026 19:18:07 +0000
From: Chris Down <chris@chrisdown.name>
To: Damian Dinoiu <ddinoiu@amazon.de>
Cc: Pasha Tatashin <tatashin@kernel.org>, Mike Rapoport <rppt@kernel.org>,
	Pratyush Yadav <pratyush@kernel.org>,
	Andrew Morton <akpm@linux-foundation.org>,
	Baoquan He <baoquan.he@linux.dev>,
	Catalin Marinas <catalin.marinas@arm.com>,
	Will Deacon <will@kernel.org>, David Woodhouse <dwmw@amazon.co.uk>,
	Evangelos Petrongonas <epetron@amazon.de>,
	nh-open-source@amazon.com, liveupdate@lists.linux.dev,
	kexec@lists.infradead.org, linux-arm-kernel@lists.infradead.org
Subject: Re: [RFC PATCH 00/13] liveupdate: cpu_preserve: Cooperative kexec
 for parked CPUs
Message-ID: <ay7Bb6ZNOx8ZN1ji@chrisdown.name>
References: <20261224124132.27270-1-ddinoiu@amazon.de>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261224124132.27270-1-ddinoiu@amazon.de>
User-Agent: Mutt/2.5 (7c45efdf) (2026-12-19)
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261225_111813_793390_4531EB51 
X-CRM114-Status: GOOD (  10.79  )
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
X-Spam-Status: No, score=-9.0 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_SANE_1 autolearn=unavailable autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Damian,

I think the general approach is right. But I do have concerns about that
every CPU parked without a workload is now taken back at boot.

Also this oopses at boot with BTI:

    Internal error: Oops - BTI: 0000000036000002 [#1]  SMP
    pc : cpu_preserve_early_init+0x0/0x124

Damian Dinoiu writes:
>This RFC presents cooperative kexec as a release mechanism, but it can
>also be packaged as a workload. The incoming kernel would then look for
>the CPUs that run the cooperative workload and release only those at
>boot. Cooperative kexec can also release the CPUs of other workloads,

I'd do that. With this design the next kernel can't tell a CPU that is
waiting for it from one that was parked for something other reason, and
userspace cannot signal anything either :-) That seems bad.

Thanks,

Chris

