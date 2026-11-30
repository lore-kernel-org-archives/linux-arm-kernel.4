Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 530E2606A31C
	for <linux-arm-kernel@archiver.kernel.org>; Mon, 30 Nov 2026 14:33:47 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=ue/71Hqx;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=Cu0u7EBB
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:In-Reply-To:Content-Type:
	MIME-Version:References:Message-ID:Subject:Cc:To:From:Date:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=jUuCNL0rvgtk5zxma4xiUNNjSGY3EWLqxsr5+RjpZks=; b=ue/71HqxRCht0G1fxWMUJXP9gC
	CdoXzNwvlgjIKdMEAhumErvBmHdtzQJBzcpAquMm5DLZLTi3rHdfy3YPbufqmfST80AUyqd1Qi8fp
	TfKYsVXyvHRRThbOSwsa2IYGo0PZjs+OsHftSnSAtJAGDINW6rnt5zY2unMf9az/SKJ4JgXSUK+uT
	NQWk3FHld0DpUCNIPRduKH7lm/lD9IpzGdx12VB7RiaWYQNV5XwLbBFZ+9bzsAOyoiTXppt4WP+U2
	1lp+qSLktMqpA1jZXmqNNdSY6EdhUb4hc4FfDZhoqWyBrLoJodapTLf30USgmHHCTyQy+tE6m7PQo
	6EKs8OYQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xY2Rf-00000004uWM-0sbY;
	Mon, 30 Nov 2026 14:33:31 +0000
Received: from mail-wm1-x333.google.com ([2a00:1450:4864:20::333])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xY2RX-00000004uVQ-16Dd
	for linux-arm-kernel@lists.infradead.org;
	Mon, 30 Nov 2026 14:33:30 +0000
Received: by mail-wm1-x333.google.com with SMTP id 5b1f17b1804b1-4a5b2be99a8so82636645e9.2
        for <linux-arm-kernel@lists.infradead.org>; Mon, 30 Nov 2026 06:33:22 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796049201; x=1796654001; darn=lists.infradead.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=jUuCNL0rvgtk5zxma4xiUNNjSGY3EWLqxsr5+RjpZks=;
        b=Cu0u7EBB+dmb2P2TDv7i/Y1JGoWPFksHyK2RdQFlCanfItr6IMFFjV1eulsc2sabFt
         LehzfeULHmcoYKRkL8XWXFwGnsUmPDcHn/j4LuV9yvvgEKg93GXviNvWPuw1C3zxWT7K
         HySDrZ9Y8Vk4Oq/6pORkUck/5Vz4fWpCXs2k8/9DyygJnXimAPQ+VyXlbpKwt1cRy38G
         nU8Cl59B56sPO5zJTVgk6dn+p6aMk2M/XiKYXCaEwEvlI9A81IsBpxTiTHOC3GYMIvk5
         MFdDjJpdDytufErGdRKYNGu+pLmUTmSMBCXXJCtwAnY9QKeEvKYG3nWRpGFYa6p9hLjF
         AEQA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796049201; x=1796654001;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=jUuCNL0rvgtk5zxma4xiUNNjSGY3EWLqxsr5+RjpZks=;
        b=x4jgwzZ9iMOt8weYN2cAnWhR36KNscAUbQtX33FSLh30Nyz4iEEd4CSD3A6xGuIoeV
         gDbw+rW7KmUhuUzLH1+yjxzAEf7qrWeaG7QJL9swF+GW8RDjXb6xWPC+wLNWlfSaGUK4
         D9c87Ynb8CFH9jISYSkNTMJaGSoaFtR0RdxuVcBGMjwoWFKFh6sH02lYa8pB1AWIv6Mp
         CyPB2wqUyn0evO4rFjlAefk0ltGPC4S9mmZcvaD/4AEmesZfvw4PkmjSWFHNbniYVgz7
         IS5KH2PBdXEi+7WH4tWFCv7ltBzI/RkjCZLfSH72DUOc5F9QvGXW4bAIKRZ/wtYFVvHr
         NULQ==
X-Forwarded-Encrypted: i=1; AL+hErEnuD7zzgOYBQDckHs3eMF5B0M6/VcWT8dyKbeQeq0imBvUBkmaCr2s8lfGEQ52Q15pxmujVNqyp4UZCjp7t8VT@lists.infradead.org
X-Gm-Message-State: APuU4Z+K2773SDRypc4gGWX/cpSVM3/SqyIkSd+VocBYXRHnSxIdPzjA
	cION3mTqT/DQXiUQejn6xOOktcP+dFMjFngH8bzgOXJCBsiWw1W3bUR1+8JFtfnFWg==
X-Gm-Gg: AZFdTZdwaY2pl64ZvQ/lbbrOwuiZjS64XwslwsJHEnWm1p8ehfF2QO+l44tDAPg4W6H
	RY9SFiKXdqnkAlRkQnok7FVeso7jf1HRve0dO2KiJsfiKUa/SoyBGjplRFAQ2XvCgkOTm4T1GRr
	iApJ5BlPEnEqpmSrWbNx1v005sLGHK2DLTaKpx18XAv99RPxanXsRYn9RwJ3DGoK9bQxVFnb0+d
	wr5OvJJI/A53fWqefObbPC9aTHZId+Qhfj0fPv4LfMYSGnSalhxx19cbwR9/y+9MyOBL03oSsk0
	08JDORy3o//UD6yUg7NUOmao7CBBxgJbqTsYmu2PE1ZDMOZS1zBymqf/c9VPLvaDv/tqYsSCh4q
	OkojYb3JE1WYzeHurkJEQe2T6sI1gug907Klzrj4eBUAx6G6b2QyTp+EvcaXXgkxEO9N9FMnOKt
	odzvqrnN2RSea3gR0Yvqx3yWKV476VyJlgRYWa8KQHdmS4sCcnfq9C5Y86Rvhc5eOgx+x2KHJVC
	V+6SE6kasQ9dK/8qXHcK+24xGVveuEhghzZxdHmSFdzYk2CcZMkqBZJJ5hlX7++xzfIZTKlbLxZ
	PrTrZi3MzjkFYk+njuTzgxR8bneIRY+7NF7SPBr3sIRMcldQYSUKnUUIrdQjOjPKA/KeAhzX3jY
	k6nhbWACAzeuz5EyBJWrQPA==
X-Received: by 2002:a05:600c:37c6:b0:4bb:7033:c938 with SMTP id 5b1f17b1804b1-4bb888147b7mr677384115e9.14.1796049200581;
        Mon, 30 Nov 2026 06:33:20 -0800 (PST)
Received: from google.com (0.182.34.34.bc.googleusercontent.com. [34.34.182.0])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bb884b39b6sm868100595e9.12.2026.11.30.06.33.19
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 30 Nov 2026 06:33:19 -0800 (PST)
Date: Mon, 30 Nov 2026 14:33:16 +0000
From: Vincent Donnefort <vdonnefort@google.com>
To: Marc Zyngier <maz@kernel.org>
Cc: oupton@kernel.org, kvmarm@lists.linux.dev,
	linux-arm-kernel@lists.infradead.org, joey.gouly@arm.com,
	seiden@linux.ibm.com, suzuki.poulose@arm.com, yuzenghui@huawei.com,
	catalin.marinas@arm.com, will@kernel.org, kernel-team@android.com,
	fuad.tabba@linux.dev, stable@vger.kernel.org
Subject: Re: [PATCH v1] KVM: arm64: Use CNTPCT_EL0 for hyp trace clock
Message-ID: <aw2JLMdh447j4sB4@google.com>
References: <20261127212743.1139739-1-vdonnefort@google.com>
 <86se0lxpti.wl-maz@kernel.org>
 <aw1BNG-g5fAkN4l0@google.com>
 <86jyluy3i2.wl-maz@kernel.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <86jyluy3i2.wl-maz@kernel.org>
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261130_063323_325945_CE77A7C2 
X-CRM114-Status: GOOD (  31.45  )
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

On Mon, Nov 30, 2026 at 11:15:17AM +0000, Marc Zyngier wrote:
> On Mon, 30 Nov 2026 09:26:12 +0000,
> Vincent Donnefort <vdonnefort@google.com> wrote:
> > 
> > On Sat, Nov 28, 2026 at 09:34:01AM +0000, Marc Zyngier wrote:
> > > On Fri, 27 Nov 2026 21:27:43 +0000,
> > > Vincent Donnefort <vdonnefort@google.com> wrote:
> > > > 
> > > > trace_hyp_clock() reads the virtual counter (CNTVCT_EL0). Under nVHE
> > > > (and pKVM without hVHE), loading a guest with a non-zero offset applies
> > > > that offset to CNTVCT_EL0, corrupting the trace timestamps. Use
> > > > CNTPCT_EL0 instead.
> > > 
> > > pKVM mandates CNTVOFF_EL2 being 0. Has that changed?
> > > 
> > > > 
> > > > Cc: stable@vger.kernel.org
> > > > Fixes: b22888917fa4 ("KVM: arm64: Sync boot clock with the nVHE/pKVM hyp")
> > > > Reported-by: Fuad Tabba <fuad.tabba@linux.dev>
> > > > Signed-off-by: Vincent Donnefort <vdonnefort@google.com>
> > > > ---
> > > >  arch/arm64/kvm/hyp/nvhe/clock.c | 2 +-
> > > >  arch/arm64/kvm/hyp_trace.c      | 4 ++--
> > > >  2 files changed, 3 insertions(+), 3 deletions(-)
> > > > 
> > > > diff --git a/arch/arm64/kvm/hyp/nvhe/clock.c b/arch/arm64/kvm/hyp/nvhe/clock.c
> > > > index f3e2619db4e4..ea4412e6737c 100644
> > > > --- a/arch/arm64/kvm/hyp/nvhe/clock.c
> > > > +++ b/arch/arm64/kvm/hyp/nvhe/clock.c
> > > > @@ -54,7 +54,7 @@ u64 trace_hyp_clock(void)
> > > >  	u64 bank = smp_load_acquire(&clock->cur);
> > > >  	u64 cyc, ns;
> > > >  
> > > > -	cyc = __arch_counter_get_cntvct() - clock->data[bank].epoch_cyc;
> > > > +	cyc = __arch_counter_get_cntpct() - clock->data[bank].epoch_cyc;
> > > >  
> > > >  	if (likely(cyc < clock->data[bank].cyc_overflow64)) {
> > > >  		ns = cyc * clock->data[bank].mult;
> > > > diff --git a/arch/arm64/kvm/hyp_trace.c b/arch/arm64/kvm/hyp_trace.c
> > > > index b9404496f977..06d6bd7aeac7 100644
> > > > --- a/arch/arm64/kvm/hyp_trace.c
> > > > +++ b/arch/arm64/kvm/hyp_trace.c
> > > > @@ -510,8 +510,8 @@ int __init kvm_hyp_trace_init(void)
> > > >  			per_cpu(timer_unstable_counter_workaround, cpu);
> > > >  
> > > >  		if (IS_ENABLED(CONFIG_ARM_ARCH_TIMER_OOL_WORKAROUND) &&
> > > > -		    wa && wa->read_cntvct_el0) {
> > > > -			pr_warn("hyp trace can't handle CNTVCT workaround '%s'\n", wa->desc);
> > > > +		    wa && wa->read_cntpct_el0) {
> > > > +			pr_warn("hyp trace can't handle CNTPCT workaround '%s'\n", wa->desc);
> > > >  			return -EOPNOTSUPP;
> > > >  		}
> > > >  	}
> > > > 
> > > 
> > > This is a bad idea. Virtualising the physical counter is extremely
> > > expensive, while the virtual counter is basically free. On top of
> > > that, nVHE is a dried up turd we shouldn't invest any effort into.
> > > 
> > > I can see two options: disabling trace on nVHE altogether (my
> > > favourite one, because let's face it, *nobody* is using pKVM on that),
> > > or reset CNTVOFF_EL2 to 0 across the read of the counter when on nVHE.
> > > 
> > > 	M.
> > > 
> > > -- 
> > > Without deviation from the norm, progress is not possible.
> > 
> > I am more than happy with nuking the nVHE support, getting rid of it should
> > simplify a lot hyp_trace.c. 
> 
> Can we nuke nVHE support from pKVM entirely? ARMv8.1 was released in
> 2014, and it is high time we start moving forward. ARMv8.0 HW can
> still use KVM as initially intended (without paying the cost of S2 on
> the host).
> 
> 	M.
> 
> -- 
> Without deviation from the norm, progress is not possible.

We need a bit of time to verify we wouldn't break any existing pKVM user, if we
can't find any issue, we'll send a broader series.

-- 
Vincent

