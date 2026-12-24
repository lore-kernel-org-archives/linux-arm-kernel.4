Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 82192606A31A
	for <linux-arm-kernel@archiver.kernel.org>; Thu, 24 Dec 2026 05:37:44 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=NhGgmw8m;
	dkim=pass (2048-bit key) header.d=pereq.eu header.i=@pereq.eu header.a=rsa-sha256 header.s=google header.b=TVn+Rdqs
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:In-Reply-To:Content-Type:
	MIME-Version:References:Message-ID:Subject:Cc:To:From:Date:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=A544WCjC2JvzLnYpJ2jISOWJfXubMjF27+oVtkmH3kg=; b=NhGgmw8mE0RrQ2GIfrOtk0fMta
	OspgJRP3X3mS0vnfksbmRMe0bz5mU5J33Ev1h8RuKlv0XMNv77rwfXqPKgYynBC5ejnSISqNOR0Jv
	GkIY1bed+qhNB9q7waWTIaWeIWNr374MhYjTutQ6dKsdEt9znFAgT2Tqb1BbXkYndllHZZM+0Pree
	vwFeVgfdjzdZ1ySiguVAUpUlTpWkXOq6wm8b4Q8U3r1lzmRZ7C3Mbp187PqMW7oQC1EMmHjrfvCsP
	p/u5EvTU0um52bc6C6kFg56gKG/kxof/wZc6TeEl3Fw9ZrEX7QZp/0y4Ic7BlhSlAsZcdj+T5fYz9
	9QdXJaBg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgbWD-0000000EXpj-0okD;
	Thu, 24 Dec 2026 05:37:37 +0000
Received: from mail-wm1-x334.google.com ([2a00:1450:4864:20::334])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgbWA-0000000EXpM-05Xv
	for linux-arm-kernel@lists.infradead.org;
	Thu, 24 Dec 2026 05:37:35 +0000
Received: by mail-wm1-x334.google.com with SMTP id 5b1f17b1804b1-4bdd16d737bso21782795e9.3
        for <linux-arm-kernel@lists.infradead.org>; Wed, 23 Dec 2026 21:37:33 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=pereq.eu; s=google; t=1798090652; x=1798695452; darn=lists.infradead.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=A544WCjC2JvzLnYpJ2jISOWJfXubMjF27+oVtkmH3kg=;
        b=TVn+Rdqs51+yygka/xViYZAFiFZm5nUNsJN8NhbjJKzWg9B0ZMAzEH57GJKK7Bueyk
         9K87KEZpxsHUQV4vn0Y0U0YyAP5+ssNenBIjoi0fQ2/Sd52vdlwd1AtsIMpy4Qosbd7W
         giCXCXdg4CKsgDPFSt5XBOKpu+3HIFstvNQGW1l5r4nzX/iG6MQLZ9V8NnLh25ukprEb
         wdMdvJYCG/kCDCc/T6EQ0T9Coe2jhj5ovr+91X5i7ujeO+O8/RvqSFUY1aiy+KNhVN5y
         2EmcCKZb8HWAo7wfGPhxm+D873FdyhEcJ36DjBC0Yqhh96y67qzBMpqxiBOh+6NUgKHc
         5sbQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798090652; x=1798695452;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=A544WCjC2JvzLnYpJ2jISOWJfXubMjF27+oVtkmH3kg=;
        b=U13njx+f6tHmkEf1EmWgZFCq9V63lNzF9IuM9C0RGawMb/3UYUdNNr65evarL8b0up
         9htYQsbVD5decbaOxcDK6y+ssu4PF0uIztQU4azL0aVBQkcRVqcj3BcEVogb4OV4aj86
         m0wecskJrLm6TIzdW7ekYDDEm3S6Dr6U3Dga/SP/NhtbLvbfXaZtBpF6tCgQbE38+cui
         0Wts7+2/IQcF23zwYMXtEr2ZHw1+7zm6pU2XXgxrmwRqCZk3vrRL+5jC76m8tIR7bW1l
         vucyylhPABhWh1HpRC8CtIOmlf6SttrFP64aasYi3ISNsALsl8UeMqXAz+hai6TjhZgN
         5mrw==
X-Forwarded-Encrypted: i=1; AL+hErE9PCbkW4ZLuFO4tEUVdrBSSeLJY8Hos/rEEnKsuvXr4gqfLyiM8YqoohyI3er0rct6my+KC/jSE4LMxzpb73oD@lists.infradead.org
X-Gm-Message-State: AB4q+uHBu4q2XDno6DRsXEDX+UIonIX+IoBWSLU47Oym3RafjtvTm9aa
	UGdw4xDmdkGlMIPUHkr0Y+8Kt7AiMZ0xPcQ0imuWg1dchl6it+nw7JsTF7VkwkS/i7s=
X-Gm-Gg: AZFdTZc1NlS0bnWbe+ysNDAwknEpXKgwwkpx85kJVZUVYlqQrZtSxB/PvAk1Tkx4dZv
	pYOVHDK6gU+OVJ1X60AhPg/kBtaFL24gSXUP2vKHcWpTTf+XK6waSbbSaFyHcWZeOztuivjEYZJ
	cWU6kUZ/a2i8uuRHK7gj6UUHQA74PzkJ/Z4A7i/1LCuSmZOmKt07MPQQJRtxf0BCaXhqgtdNbjI
	tRucvLwji6CJPCg+nJVq0VVmhZjl5n6xpUaRvIsRqvPamMsQhZit5ygXy8ru1SQZlJ7tWKkae+C
	Za7iOdBqrcvY9tnGAFPQpQgJMgDdC9RRKMrRVrplD5j0SHLMO/XBPuhqBQwMMktZzKxaaWUSleS
	m8eZT3ZsUWxch5+Cf8usw6sR2pZRbk1V1ogZpEB08iQiVTyKIJjfx3riipqSOPjt5ZOwWxqZxr4
	bTARoyl1K6ur4hBsujM1ZYNshIHecfW5f6nflxJW+cbSfPRkF6EaSLMav4SFWMLh1iiheaM222k
	DMHUwT51L/SKAvKXuZcVJg/UNMWWyLW38xStwN/wXySJyJCL2Xr8ScPyH/USK/+biQ2A7d2zjwi
	hwT6q/1rpWPq+Q8FnWw51kkwSQIkSz2kdnmjGg/r
X-Received: by 2002:a05:600d:650f:20b0:4bd:972f:d351 with SMTP id 5b1f17b1804b1-4bdcf891513mr87729785e9.7.1798090651206;
        Wed, 23 Dec 2026 21:37:31 -0800 (PST)
Received: from localhost ([2c0f:3d00:6be:8900:ce5e:9212:ea4b:f30])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdb101cc59sm374397735e9.4.2026.12.23.21.37.30
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 23 Dec 2026 21:37:30 -0800 (PST)
Date: Thu, 24 Dec 2026 08:37:27 +0300
From: Dan Carpenter <dan@pereq.eu>
To: Oliver Upton <oupton@kernel.org>
Cc: Marc Zyngier <maz@kernel.org>, Fuad Tabba <fuad.tabba@linux.dev>,
	Joey Gouly <joey.gouly@arm.com>,
	Steffen Eiden <seiden@linux.ibm.com>,
	Suzuki K Poulose <suzuki.poulose@arm.com>,
	Zenghui Yu <yuzenghui@huawei.com>,
	Catalin Marinas <catalin.marinas@arm.com>,
	Will Deacon <will@kernel.org>, Mark Rutland <mark.rutland@arm.com>,
	Eric Auger <eric.auger@redhat.com>,
	Andre Przywara <andre.przywara@arm.com>,
	Paolo Bonzini <pbonzini@redhat.com>,
	Sean Christopherson <seanjc@google.com>,
	Shuah Khan <shuah@kernel.org>,
	Sascha Bischoff <Sascha.Bischoff@arm.com>,
	Karthik Bhargavan <karthik@pereq.eu>,
	=?iso-8859-1?Q?Cl=E9ment?= Blaudeau <clement@cryspen.com>,
	linux-arm-kernel@lists.infradead.org, kvmarm@lists.linux.dev,
	kvm@vger.kernel.org, linux-kselftest@vger.kernel.org
Subject: Re: [PATCH 0/5] KVM: arm64: vgic: Fix some minor vgic initialization
 bugs
Message-ID: <ayyvl59iZePA1A_I@stanley.mountain>
References: <20261218-vgic-setup-v1-0-b4fac7ab895f@pereq.eu>
 <aywpGSfJYpr282mA@kernel.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <aywpGSfJYpr282mA@kernel.org>
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261223_213734_096431_EEACB200 
X-CRM114-Status: GOOD (  11.20  )
X-Spam-Score: -2.0 (--)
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
X-Spam-Status: No, score=-7.2 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Wed, Dec 23, 2026 at 12:03:37PM -0800, Oliver Upton wrote:
> On Fri, Dec 18, 2026 at 02:21:02PM +0300, Dan Carpenter wrote:
> > These are minor bugs that affect vgic initialization.  They come
> > from our formal analysis at Pereq.  I don't think any of them have any
> > effect on real life, but they're hopefully easy to review.
> 
> Besides the sashiko bug and my changelog nitpick this all looks good to
> me, care to respin?
> 

Yep, I'll respin.  But I'm out of office until Jan 11.

regards,
dan carpenter


