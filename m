Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E950960A2637
	for <linux-arm-kernel@archiver.kernel.org>; Thu, 10 Dec 2026 02:30:30 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=4XmETH7K;
	dkim=pass (1024-bit key) header.d=chrisdown.name header.i=@chrisdown.name header.a=rsa-sha256 header.s=google header.b=TJuCGpCc
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Type:MIME-Version:
	Message-ID:References:In-Reply-To:Subject:Cc:To:From:Date:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=1HqlrhnNc97sJExdqXtUDLchUf6v+7A67170hNIG/uU=; b=4XmETH7K5rJemJEMdQpEZzkkxy
	liMH0+dcHfBJG2hl7UgN6ebNPoc7QxilIhdeIUVo3Apg5CR/A/IITBeI3Z+njRdCNBf8oy4byOcKv
	8rbw7ETyYR1jrPzWOzIDYJSxLuaQOLJMiT0NAu2jH3ppWiXCM7K6Dk906SwChlx0xsgLttIi8kJCl
	26kMTfLIghD3iI/Gb90dPm5Z5OrwemEo9AMYEx9EIkw8BWxbZeJHt/WW9Yzhe0spIG7v+DVTsgt2w
	iIkG8a2sgqS3yIJzERvr0HBSrgD68V50tdnDTpqCrkQRtZ3bCLgezdKXMhl0a2BjHv7qqAcGJGNjx
	WYXsHd4w==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbTvJ-0000000Dhwr-3J1B;
	Thu, 10 Dec 2026 02:30:21 +0000
Received: from mail-yw1-x1135.google.com ([2607:f8b0:4864:20::1135])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbTvH-0000000DhwA-2z6H
	for linux-arm-kernel@lists.infradead.org;
	Thu, 10 Dec 2026 02:30:20 +0000
Received: by mail-yw1-x1135.google.com with SMTP id 00721157ae682-8b4e04eda5aso13103837b3.1
        for <linux-arm-kernel@lists.infradead.org>; Wed, 09 Dec 2026 18:30:19 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=chrisdown.name; s=google; t=1796869818; x=1797474618; darn=lists.infradead.org;
        h=user-agent:content-disposition:content-type:mime-version:message-id
         :references:in-reply-to:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=1HqlrhnNc97sJExdqXtUDLchUf6v+7A67170hNIG/uU=;
        b=TJuCGpCcsVDSd9uQdyXiXlNKOueVEEjnSZdbsiRL1X4OpKyG8XgKZtWzrKfRnHQ/00
         1X1ML3S7ZseODBLsy/BD3w22TmRzlT4ORmpahLFvODFR7CDOg17th0TStrgRQkYv2Qgi
         0ZtTSrsbF0Lbjhhx9ZE6dq2tbRgtcl237TZUQ=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796869818; x=1797474618;
        h=user-agent:content-disposition:content-type:mime-version:message-id
         :references:in-reply-to:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=1HqlrhnNc97sJExdqXtUDLchUf6v+7A67170hNIG/uU=;
        b=iBwoBpQrrPW0ErTdqOoh3cy6HXqop1m4dNdgSXqC/ZbTAPudcrlCkkoUPbGt4aAz6A
         NwTnxprZ5NLL8MfSG64aTMNembmqEMApgv6RATzINiQnSEXDON5zBSy+Qmt8zSX+dMGr
         9Z7+n7y5e+3Fa8r4cMnBJ1VHO2FXYm6nRVA45N8DTLJiJesYzI1zbz0p2dPAEZuI3eKx
         GKncGh/qqEFQeTObiGBJ5gi9wNY54KU3tlO7qy4ZKWAM9NcY0UZzSf45YIyNB0BxvmIp
         l9gXNNX/q7pIYkJghFy3/7WbsUCBiCX/Uu+i4wnG80iCnTQ2fzc+Gf/0L+RxJ7LRUTKP
         oiMg==
X-Forwarded-Encrypted: i=1; AL+hErHEUJE4k18ZWZvCdbPfZ1cZy64kFKOUJ3Q9wHz2BOjwikWnevKg/9ZUnr2zvNM6gCX/UKQq2qBWtQxWB0NzjPPs@lists.infradead.org
X-Gm-Message-State: APuU4Z90kgGY3A7jbc7R9QOHuoawulXbJsYLdVFVidrWkUnH2SCKMQzg
	oLj5gtj5EmPujw+33TiPdfEhobkXk0EfzZRm1dD6Du0s199PY/g5mQwkVq9aXnbxUzk=
X-Gm-Gg: AZFdTZcexIsuqfecOyTMdr+yRhTpNCIjx1GLaOEd1cfQ4tkC/jYfJK3M8KfwGPJTu7s
	WcNBBUHklxAyR2HyIeIPC8M2EeMeEvneOlr5ivLQ204iP4dlY26SHnOMVuAUT/5SD0HIcEQOYjr
	W8+6lFguZlHSrxl7YW7Hb9imTAEN8uYUn4PXAUImfobzk5T8O2A4YIXuT+jHCon/SZyVLbsJxYb
	mZ+nDQXCKzOB2bUIDzCB7yYQn5ExVleKUBCzsksQM6dfLFgB/uWHEEkm4PmMwZFojhSPneyXmYA
	xM7AlMNehUog2w9l5KdTl63YSj1WFWtDI/ApxEZAC+yTJanQzZ7cX9sbFuz7l+rjEnHdRIa34+p
	ns1+ziJgptzpokKs+nRP6SKfMhkUnTjfcuiJaLRbPrpU+K2d/VakAEDfpZWpt+hjy6qkMEVFxjr
	9TpvfRFRK/fXWsSeU5u6sresEnlOudvB+vm4BaLZkUHdvwh1U+FGNwMwnV8i4M3g2nWqO36T6se
	//AZsk4ia9uXAYCl4WdxFXW9G740ijTK+OP7M69y+EMrWPZxON+jMGwtigzafKWCRHKUv/QDIxk
	JTncm/5BQHoFqPzjURoE17/IwhgnnjJVVmmNzwUejWH91b45ataYo5KFu/NLDm4RZQ6ykvB68Qq
	9U+HS/NWhySg12Tgau6HxQQh2i9QcZ4FC1W6+GUokOj3n439lPPu6ccfU2vqWmam7K3iEglp9i4
	+MI/MGeaMgqgFhgMDNYEjNoVsuGlRsRxJxruDU7T8S4i1TwJCuYuK6ytX0C702r3WQ24azFxIA0
	Fof56bEZRIMgygNa5Wv
X-Received: by 2002:a05:690e:1389:b0:67b:fe7e:3795 with SMTP id 956f58d0204a3-6802db4dc05mr2814688d50.74.1796869818244;
        Wed, 09 Dec 2026 18:30:18 -0800 (PST)
Received: from localhost (c-73-207-185-9.hsd1.ga.comcast.net. [73.207.185.9])
        by smtp.gmail.com with ESMTPSA id 956f58d0204a3-6802cac6d12sm2219575d50.4.2026.12.09.18.30.15
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 18:30:16 -0800 (PST)
Date: Wed, 09 Dec 2026 21:30:13 -0500
From: Chris Down <chris@chrisdown.name>
To: Mukesh Pilaniya <mpilaniy@redhat.com>
Cc: Catalin Marinas <catalin.marinas@arm.com>, Will Deacon <will@kernel.org>,
 Mark Rutland <mark.rutland@arm.com>,
 Andrew Morton <akpm@linux-foundation.org>, Baoquan He <baoquan.he@linux.dev>,
 Mike Rapoport <rppt@kernel.org>, Pasha Tatashin <tatashin@kernel.org>,
 Pratyush Yadav <pratyush@kernel.org>, Nick Terrell <terrelln@fb.com>,
 David Sterba <dsterba@suse.com>, linux-arm-kernel@lists.infradead.org,
 linux-kernel@vger.kernel.org, kexec@lists.infradead.org
Subject: Re: [PATCH 1/3] arm64: kexec_file: add EFI zboot image loader
In-Reply-To: <20261209-zboot-loader-v1-1-a2965470b6f1@redhat.com>
References: <20261209-zboot-loader-v1-0-a2965470b6f1@redhat.com>
 <20261209-zboot-loader-v1-1-a2965470b6f1@redhat.com>
Message-ID: <axoOtfpOog4nFIkn@chrisdown.name>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
User-Agent: Mutt/2.4.3 (cc9e3943) (2026-10-09)
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261209_183019_771657_DDA30BB3 
X-CRM114-Status: UNSURE (   6.93  )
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
X-Spam-Status: No, score=-13.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS,USER_AGENT_SANE_1 autolearn=unavailable
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Mukesh,

Thanks, I tested this and it works well.

Reviewed-by: Chris Down <chris@chrisdown.name>
Tested-by: Chris Down <chris@chrisdown.name>

Chris

