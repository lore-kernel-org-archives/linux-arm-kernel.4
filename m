Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 369FF606A327
	for <linux-arm-kernel@archiver.kernel.org>; Thu, 10 Dec 2026 12:36:27 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=vlp/PjLV;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=Sbredj5A
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:In-Reply-To:Content-Type:
	MIME-Version:References:Message-ID:Subject:Cc:To:From:Date:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=DT1NhL2aaT/eFhNLFDZUCqJsGlQxIaLpB4shYEleLfg=; b=vlp/PjLVfweNRvl7cuxxw5Qz6r
	17EQ/eyZlllfb/6Y5Eev+8nHG7rsf2vwIHm+bXbzv5xlexP5vhHw8hMgBzZEf9DsBJF7chxxhk7em
	Kjt+GD8r81EtC1erqGaPojSVBmNcbLozx1kHEDOatPoBrSTqSJKRhezvb0faqrxgQHl1hcehCbjXk
	VIAtxpZinKct3dVRJAi9IVyEn1fj6hWZpwAgr6rCQr3YKWV5iOy9qnjVkuras5jOcrjiCDJPjO9a0
	ktd+IwBonmc3DDQOq5zNqVMiyucHl/biQXfwPE2Lr0pNhVeF2H04dJujYksBg6QQxYdwn13XkXRV+
	EQy7lkWA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbdNk-0000000F2LZ-3P2k;
	Thu, 10 Dec 2026 12:36:20 +0000
Received: from mail-wr1-x42d.google.com ([2a00:1450:4864:20::42d])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbdNa-0000000F275-0SGR
	for linux-arm-kernel@lists.infradead.org;
	Thu, 10 Dec 2026 12:36:15 +0000
Received: by mail-wr1-x42d.google.com with SMTP id ffacd0b85a97d-48dee593f18so471948f8f.3
        for <linux-arm-kernel@lists.infradead.org>; Thu, 10 Dec 2026 04:36:09 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796906168; x=1797510968; darn=lists.infradead.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=DT1NhL2aaT/eFhNLFDZUCqJsGlQxIaLpB4shYEleLfg=;
        b=Sbredj5AxFVoPD51xe6cW0sIdMIEuMLqxzJGZSrW721D20aiKo4PLcXZnxAKR7iesi
         0IgFTcLsoyc0pCvgXCzcdobN/OoF9PD6KI6f9Vh7brqNeRC6ByTvx5rd7z+reXyE700p
         c9B50K8Wz3f5RXmZ4TkzlL4818vfcINLpPn7/ZcKChu0H1A6mHDfKz+Mcfi8ksEJLegS
         OzsFQzKQQjnDKCCeeKoidBhpwb5nElz9IJUynHjKSraOgI8lgakoJmVhgj3Z8h9cjSk9
         u/RG0vJ4QBSjJC7B/i/AG6P5TdcGWbvmLM0IM9FD1FbTxjyTnSHTXNfcv/xvoOvur9Z8
         9afw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796906168; x=1797510968;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=DT1NhL2aaT/eFhNLFDZUCqJsGlQxIaLpB4shYEleLfg=;
        b=20anLT3P0PIUEBh6rVKnbL6iHt9mpcDYTeJrF1MAPWCdwtpXj6fmnZN2RqsOwD55Hr
         uPJEv242H2DyFFKRHJ1OFTpb9Tyj9KO0iR/DQtvSjnhxfGIMgaMeK/9r/volsVb/8Uel
         daEXeQNklfFjSfsq9/kp0cbkBLEnZPyn6jIRxicJVf0VcpYkbas+0RaegjvO016UQoYg
         Mx4tz4dpyzUnF5QCzjFsscuvUm+bJEr4kWiiOcOm7dU3k0lze7CfLa6BKTHN+byEk1kZ
         gP9FYduCshafHB6RJVSXxxgpsz4DxkIjxpx73hIXYk+ybVD0EvJAaXLRhK7WESZHaFNA
         9CUg==
X-Forwarded-Encrypted: i=1; AL+hErHfsT0jiQ3x5Nos3ivGsRAbwqNVi4ZErBhVi3NgIp0oTKSrUDYCbbfrh/GEg6b3zANdu8wQPDmILCdqXFgDvfOa@lists.infradead.org
X-Gm-Message-State: AB4q+uEcF6ZLVzY0Ay+b/SqefDLPQJYMkOmLR/2CR67VbBjt4ZN/RATt
	x16C/3zeRr8BAZguWFmRitgzvc7ESr+ow3F4rwYcKEF7dk7+cUwBiXjdNqrkctOUQw==
X-Gm-Gg: AZFdTZfthiVO9JnV7FrXm1OWYyCWZ9ncyBY7bAgqsOXNzaDm4FsVQyETNoUQ/5AzATU
	2jAjfyBSy/RuY/gG1Z8kO2ta8PW8K+QFupGk1gVkSNe5L4eZsLbO8EikPoozdQhaTudhWeCie7M
	FO4tF5XoqNg9gZ1M1pm/INXLVL2z3X9crFixiHAI750VOqQ3kguV/bZbEqBKBWoRK8YwQbri2TF
	VazKHEv+6hpfQ9J0ydUhFx1Vche/a8xu+eye7xLTR1XJDXB6VHP+x1A2xT9J0f1aTNtlNwmXaLu
	aoOlMh+xQxUK0Z+HOpVm8Zp5GOS9dicmQb+RItdEFGQFH7gwTqyCGRlyNIv4zSgbryyFpIfzqrP
	IvuWBWHYEz7EyrKzuE1slplmm1Dw0pQWJuWWXZtRxpUIFZ/QBXGvNOL3tyYnmlHuXsQ1LYymXmw
	oZZ+hBGxmBSM/oBn7tV95Q65LMZQR77Z8mm/hKUC4FzCa641G36Ug2Eb8XNfFHVz3vrgfbtQzGj
	5GfZaPzZlzo5wjjWiJEkBfidLFpP8WgmuYsn2X6jxmmRw2Nz1ZgXbwRmyBt7JnPQYkKqcxDucfx
	BtZSO62O1sPO3Mbr+dC2HH41RP1PQyEg/9CjuXBiVkaVFskT1RH6fhD5GNYqJhDETClftJCz1eF
	jtRqp7ArBnkqThFY+SsBMdp9CntMH2fI2Wg3dfyrWR44=
X-Received: by 2002:a05:6000:2c05:b0:4d0:6f3e:382b with SMTP id ffacd0b85a97d-4e03a35b41fmr11075736f8f.0.1796906167745;
        Thu, 10 Dec 2026 04:36:07 -0800 (PST)
Received: from google.com (0.182.34.34.bc.googleusercontent.com. [34.34.182.0])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e02a338ef7sm13722289f8f.57.2026.12.10.04.36.07
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 04:36:07 -0800 (PST)
Date: Thu, 10 Dec 2026 12:36:04 +0000
From: Vincent Donnefort <vdonnefort@google.com>
To: Fuad Tabba <fuad.tabba@linux.dev>
Cc: Marc Zyngier <maz@kernel.org>, Oliver Upton <oupton@kernel.org>,
	kvmarm@lists.linux.dev, linux-arm-kernel@lists.infradead.org,
	linux-kernel@vger.kernel.org, Joey Gouly <joey.gouly@arm.com>,
	Suzuki K Poulose <suzuki.poulose@arm.com>,
	Zenghui Yu <yuzenghui@huawei.com>,
	Steffen Eiden <seiden@linux.ibm.com>,
	Catalin Marinas <catalin.marinas@arm.com>,
	Will Deacon <will@kernel.org>, Mark Rutland <mark.rutland@arm.com>,
	Quentin Perret <qperret@google.com>
Subject: Re: [PATCH] KVM: arm64: Retry a long-term pin of a protected guest
 page on -ENOMEM
Message-ID: <axqctLSQhiokrMU4@google.com>
References: <20261209082612.248647-1-fuad.tabba@linux.dev>
 <axpsPsUK67f2h7HA@google.com>
 <CA+EHjTzS2MLmwh5AM8PCzMvb6SwgVvMvhSFEqiu-JG+2y295Ag@mail.gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <CA+EHjTzS2MLmwh5AM8PCzMvb6SwgVvMvhSFEqiu-JG+2y295Ag@mail.gmail.com>
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261210_043610_320755_0B3224D9 
X-CRM114-Status: GOOD (  16.36  )
X-Spam-Score: -14.3 (--------------)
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
X-Spam-Status: No, score=-11.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIMWL_WL_MED,DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	FSL_HELO_FAKE,HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS,USER_IN_DEF_DKIM_WL autolearn=no
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Thu, Dec 10, 2026 at 11:06:10AM +0000, Fuad Tabba wrote:
> Hi Vincent,
> 
> On Thu, 10 Dec 2026 09:09:18 +0000, Vincent Donnefort
> <vdonnefort@google.com> wrote:
> [...]
> > It feels like we might as well take the write lock directly? The hypervisor
> > abort path is serialized anyway.
> 
> Will do in v2.
> 
> > Alternatively, I am not sure I understand why return -EAGAIN isn't a good
> > solution either?
> 
> Returning to the guest fixes the race between vCPUs. However, GUP
> returns the same -ENOMEM when something other than a vCPU holds the
> reference and doesn't drop it, e.g. a page vmspliced into a pipe that
> isn't read. KVM_RUN fails there, with or without this patch. If KVM
> returned to the guest instead, the vCPU would keep taking the fault.

I see, and returning an error is probably better than looping the fault as this
state is probably not just transient.

> 
> Cheers,
> /fuad

