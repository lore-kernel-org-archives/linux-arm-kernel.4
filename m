Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DAABE606A32D
	for <linux-arm-kernel@archiver.kernel.org>; Mon, 30 Nov 2026 09:26:35 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=OU5RZV1y;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=iMZRMjH/
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:In-Reply-To:Content-Type:
	MIME-Version:References:Message-ID:Subject:Cc:To:From:Date:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=GhSYMSnbmwfdV8WtY8RK3XGxc6k3FObENPFH6Z5osSY=; b=OU5RZV1y4uz55YYXGtOowVUGJt
	p67p4VdJH765AwvDzvrzb5inqzOScxPNTlDgWe3Sfi7rI/loO2kh1eREqRvY66hBaeIn/U1yLReKZ
	iqCJ2I5Q9JfJAq8M4V73yVJ4RYAeq9gvvS/v6jMrwpxbP+w7PW9zuynqDo2ybnkXay8hRBDN0fFBM
	Dg5SBoqJGFWCuqQYHWyz2YO4kbtCCZFtm1W4E3y1850LL/+xPZbhkZOXON1EPv0xBFtobKPItRWTV
	D9vTRRk+DJNK0NT2uOqQZYaYPCvKjqkeTW7tIyDsxkVN+nqWFJnBg6LeI8j6QYnQgZ3OlPKzu9tnc
	UTtsTxzA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xXxeR-00000003vpF-1mbd;
	Mon, 30 Nov 2026 09:26:23 +0000
Received: from mail-wm1-x32f.google.com ([2a00:1450:4864:20::32f])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xXxeO-00000003vo8-30ad
	for linux-arm-kernel@lists.infradead.org;
	Mon, 30 Nov 2026 09:26:21 +0000
Received: by mail-wm1-x32f.google.com with SMTP id 5b1f17b1804b1-4a35ac4475dso72231655e9.2
        for <linux-arm-kernel@lists.infradead.org>; Mon, 30 Nov 2026 01:26:18 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796030777; x=1796635577; darn=lists.infradead.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=GhSYMSnbmwfdV8WtY8RK3XGxc6k3FObENPFH6Z5osSY=;
        b=iMZRMjH/qetwxFsRbxwCYbf35Zqw5y2mngApDFcULpEu9Ay1LBakiS0C/ybViLzYDv
         HM3mpnxVcBwqFE4EPCntT5OJ+2+FZEZDIpfj0aBJIcsH1lpbBDHWZbslDbikAMGcMRJU
         458A69Vl42zXd3AeSWK7LGqYJgV4s5/HZhtanFVRhi3+WV+USQkfr8+o9TxEM0HJZgKw
         t7wWY+djF62QCNOCC2VutOI6YlGoBuCuvnZOCvhr6ndYIH3YJbnmZOKc8I31oHRGEjF+
         FUwE7xiiDsSMH+RjtgXTe0A03x0ZBv41XwL4pVEAvWo2wJiPY8bplT1HRssJPuvj/Ijh
         r6MQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796030777; x=1796635577;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=GhSYMSnbmwfdV8WtY8RK3XGxc6k3FObENPFH6Z5osSY=;
        b=JRIrjXfvjw7HBic0IxFTRDuVuWqCU6687Ykog65FIe6S1CdGRnPp6gv540z7ehZGEu
         UlpTEq+uFKv5q52PcXEkWloquRQ4MCR24DBawWtvEGtrdHPJyAViVsMfhuv8A+CTVWmn
         2kJECSrIpXthApFbsEUY3oiFcISshEf7ZB6yt47Cy+63m2fyGVSuRZ3F+QD2n1bJYrj8
         +efFDW5cKo9b3gMb59gOEpr0pYf70Opco7BfL5yzdZLJn4z3GHk+2AARZ2dnhU9+i8+g
         eTBiNHomq1qyB8McVa1lWCfj2sOiXbYrrSXTN5KyAzySd8Jz/7j1iwUDN/0ZAp6t/svv
         SFUg==
X-Forwarded-Encrypted: i=1; AL+hErElOH7g9DAK4J3ANK3EOaWXTdMyY5YFYpNmFUys+sw3RpoNcDeUTzm6qhQprhuehPjok0n+X7p89HaLg+0Xi0uf@lists.infradead.org
X-Gm-Message-State: APuU4Z/qE5vWXSCI7UG05LAWnQo9tSnhbzAw+Sy8hWREDgU7fVSz51uM
	smaWd13fbULsJjnxhHLQSVWBvJbYoSM1iUwz1V8T7N1JaWJC/NlRrvXY7RRvkDMLWQWbUx6+4M0
	7E85yew==
X-Gm-Gg: AZFdTZf1rgt2utkNv2bCYRmNJrlzoFpf87+1+vxyQoUKJ/AJDrfOWiHJfbetCcLqV/M
	6sxb+PlKlzPedZ8fAYjMxybbPrArO1c4LLYlx4r03ZXIwkFVeOB549gn6nsCdLgnlHg6wowvbZu
	Cd9Ieb2J+rIIzWWrICUpPBQcJKgqeIxBol7KCp/5NXviY0GG7nX7+IluCjGARBjM7X2XJw4ixyD
	A65+LGy1C6nbwdqGJiSxuhFDjJQZLiyxbhly9BH0Ro/R8TmM0pnk5yM2q6YUO/d4y7Dd2jBuWmi
	qGRc1Rq7+yCuXBIZvzdmx7rxESVrnI03Z/PbgXfzx6DPoFSHY/EZvE7eeeiNHLAn5tSHOgK+2dO
	rs0PM8qYXCrnZNzQs11SNaGxMIA4zgR7Z/Fu4bVwmXdRpFOPO1aPRNWMP/145UOzaNrxoV0PUW5
	vOHLwQqHZRfyTfqI+RT315AS4D1CblU/kowtqeksNTNXjjWX12EAt276SaQHd6J/x6ziYGS1Shv
	K4P9L8qfdssVKNF9sbiGW2Ly4Qg+UZVtgF/80ILOAHuKUOtP/+5YrpFZYMN1S91YFmnNc1NKW/f
	484TRqG6SCq0meUYMTWc8tMJ1qKKJelqIBmGoXaBRA4hhmV3dPf9sPrnp1ZphDgsKXv2MDxQ+mT
	T3ebomzUWsl3lG/5acrGqrw==
X-Received: by 2002:a05:600c:530e:b0:4ba:eb:eb9b with SMTP id 5b1f17b1804b1-4bb8880aba2mr642776165e9.8.1796030776773;
        Mon, 30 Nov 2026 01:26:16 -0800 (PST)
Received: from google.com (0.182.34.34.bc.googleusercontent.com. [34.34.182.0])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ab6a67f1b2sm58955878f8f.25.2026.11.30.01.26.15
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 30 Nov 2026 01:26:15 -0800 (PST)
Date: Mon, 30 Nov 2026 09:26:12 +0000
From: Vincent Donnefort <vdonnefort@google.com>
To: Marc Zyngier <maz@kernel.org>
Cc: oupton@kernel.org, kvmarm@lists.linux.dev,
	linux-arm-kernel@lists.infradead.org, joey.gouly@arm.com,
	seiden@linux.ibm.com, suzuki.poulose@arm.com, yuzenghui@huawei.com,
	catalin.marinas@arm.com, will@kernel.org, kernel-team@android.com,
	fuad.tabba@linux.dev, stable@vger.kernel.org
Subject: Re: [PATCH v1] KVM: arm64: Use CNTPCT_EL0 for hyp trace clock
Message-ID: <aw1BNG-g5fAkN4l0@google.com>
References: <20261127212743.1139739-1-vdonnefort@google.com>
 <86se0lxpti.wl-maz@kernel.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <86se0lxpti.wl-maz@kernel.org>
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261130_012620_774867_BB00E153 
X-CRM114-Status: GOOD (  24.18  )
X-Spam-Score: -17.6 (-----------------)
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
X-Spam-Status: No, score=-23.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIMWL_WL_MED,DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_IN_DEF_DKIM_WL
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Sat, Nov 28, 2026 at 09:34:01AM +0000, Marc Zyngier wrote:
> On Fri, 27 Nov 2026 21:27:43 +0000,
> Vincent Donnefort <vdonnefort@google.com> wrote:
> > 
> > trace_hyp_clock() reads the virtual counter (CNTVCT_EL0). Under nVHE
> > (and pKVM without hVHE), loading a guest with a non-zero offset applies
> > that offset to CNTVCT_EL0, corrupting the trace timestamps. Use
> > CNTPCT_EL0 instead.
> 
> pKVM mandates CNTVOFF_EL2 being 0. Has that changed?
> 
> > 
> > Cc: stable@vger.kernel.org
> > Fixes: b22888917fa4 ("KVM: arm64: Sync boot clock with the nVHE/pKVM hyp")
> > Reported-by: Fuad Tabba <fuad.tabba@linux.dev>
> > Signed-off-by: Vincent Donnefort <vdonnefort@google.com>
> > ---
> >  arch/arm64/kvm/hyp/nvhe/clock.c | 2 +-
> >  arch/arm64/kvm/hyp_trace.c      | 4 ++--
> >  2 files changed, 3 insertions(+), 3 deletions(-)
> > 
> > diff --git a/arch/arm64/kvm/hyp/nvhe/clock.c b/arch/arm64/kvm/hyp/nvhe/clock.c
> > index f3e2619db4e4..ea4412e6737c 100644
> > --- a/arch/arm64/kvm/hyp/nvhe/clock.c
> > +++ b/arch/arm64/kvm/hyp/nvhe/clock.c
> > @@ -54,7 +54,7 @@ u64 trace_hyp_clock(void)
> >  	u64 bank = smp_load_acquire(&clock->cur);
> >  	u64 cyc, ns;
> >  
> > -	cyc = __arch_counter_get_cntvct() - clock->data[bank].epoch_cyc;
> > +	cyc = __arch_counter_get_cntpct() - clock->data[bank].epoch_cyc;
> >  
> >  	if (likely(cyc < clock->data[bank].cyc_overflow64)) {
> >  		ns = cyc * clock->data[bank].mult;
> > diff --git a/arch/arm64/kvm/hyp_trace.c b/arch/arm64/kvm/hyp_trace.c
> > index b9404496f977..06d6bd7aeac7 100644
> > --- a/arch/arm64/kvm/hyp_trace.c
> > +++ b/arch/arm64/kvm/hyp_trace.c
> > @@ -510,8 +510,8 @@ int __init kvm_hyp_trace_init(void)
> >  			per_cpu(timer_unstable_counter_workaround, cpu);
> >  
> >  		if (IS_ENABLED(CONFIG_ARM_ARCH_TIMER_OOL_WORKAROUND) &&
> > -		    wa && wa->read_cntvct_el0) {
> > -			pr_warn("hyp trace can't handle CNTVCT workaround '%s'\n", wa->desc);
> > +		    wa && wa->read_cntpct_el0) {
> > +			pr_warn("hyp trace can't handle CNTPCT workaround '%s'\n", wa->desc);
> >  			return -EOPNOTSUPP;
> >  		}
> >  	}
> > 
> 
> This is a bad idea. Virtualising the physical counter is extremely
> expensive, while the virtual counter is basically free. On top of
> that, nVHE is a dried up turd we shouldn't invest any effort into.
> 
> I can see two options: disabling trace on nVHE altogether (my
> favourite one, because let's face it, *nobody* is using pKVM on that),
> or reset CNTVOFF_EL2 to 0 across the read of the counter when on nVHE.
> 
> 	M.
> 
> -- 
> Without deviation from the norm, progress is not possible.

I am more than happy with nuking the nVHE support, getting rid of it should
simplify a lot hyp_trace.c. 

-- 
Vincent

