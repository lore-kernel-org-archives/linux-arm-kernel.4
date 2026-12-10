Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 09DF160A262E
	for <linux-arm-kernel@archiver.kernel.org>; Thu, 10 Dec 2026 08:55:51 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=WqlrZsWA;
	dkim=pass (1024-bit key) header.d=thingy.jp header.i=@thingy.jp header.a=rsa-sha256 header.s=google header.b=e+i7qDU1
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Type:Cc:To:Subject:
	Message-ID:Date:From:In-Reply-To:References:MIME-Version:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=zFVorOji8RLB6rNBHYWUvZADN59ceO8CDwUyickXtzo=; b=WqlrZsWAt8+U7ykGCHlUquqZ5j
	yMAkqaTyT8EdOoPEf99gcr4wiO5YcZSeqWM7Rou/xW3a0wJ8fSCru9MEiRuT6G3iElZRQV8fOkjsr
	pL56iey9l3WMMyQcE50AsK7+5R6L01LTR6l7cBp6p0C4VQ+i/ZulX7mf0HO4pRHHVfFUOz33zGEVM
	Yz7R3HHC4mSJUMBo5Kv7svRdovhruvQPjwU/26t2QNRLBxyzrxctvKJTD+KAUJgZv0/uujitF2jN8
	6KRmvgRpbQfPuQx/WaSDG9b6gHnArEHT5gohy2ziZi+B6DFTunyWm0GeHJBNzSPO0ZIC4LaXvjpfI
	Q7pVdkqQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbZwB-0000000EFL4-2u4N;
	Thu, 10 Dec 2026 08:55:40 +0000
Received: from mail-dl1-x122a.google.com ([2607:f8b0:4864:20::122a])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbZw8-0000000EFKB-2q31
	for linux-arm-kernel@lists.infradead.org;
	Thu, 10 Dec 2026 08:55:38 +0000
Received: by mail-dl1-x122a.google.com with SMTP id a92af1059eb24-1b5ade5e0c1so701048c88.1
        for <linux-arm-kernel@lists.infradead.org>; Thu, 10 Dec 2026 00:55:36 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796892936; cv=none;
        d=google.com; s=arc-20260327;
        b=Ln2HQ66WFKfKCLs442C+93mRPfmtrV2uwzTikQ+LJlcVIMK7vZPzrktxASqnCUa7fN
         6nm+WrCfhSynRWIOsikZ5LCJ6I7uxie42MtW5RJSQnCOB8gjjnCT2BeVLWApj7h9SRk0
         o8E1Gyabqe4dg4rSy/zT8+8kd1c2dafvs6soJRrsjYIZyvMz6tDewCGYqspwW9FX0Eeb
         iddhoFC+9uCxv7u7Hckyds8tk+p13nAIQJwbWUlWhVNmg2aZySi58wZWyJnbThSgbr83
         KXARiJpih6TMif+2kbvpZzDULGbeqa8Ysr6aHSEitEUgSauKnYlrfeUX3hHzQfWinu4z
         ONWA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=zFVorOji8RLB6rNBHYWUvZADN59ceO8CDwUyickXtzo=;
        fh=RCbTlWjNIg8zQcSW/FfGYuO6EghhyiF4XApYF96Tof0=;
        b=KJdXndEAKUpQrOEI7ToF6EOuAZ1PS+CURajO/BJVjjUVo14o0NnhRbfrIoBandZPz9
         /fiFeUUB0MErbPlqlfX8I1laEmVKw7O5l0bulAxUkLPQoQktrzaXTQP/PBegLqINRHbs
         PcI7D4tYW3dn81BflvG9liX8mdIf0iR67UoyCzfyUe4AGkdgF9w+HUaE12DOg9yC4KFp
         10uVP7fvd/b+3iggYId2tq4so7ED7NOeNbZ9Ydj5UobPdSkydqZKXfa2P5d4MA0BwuL2
         zEoSoAf3x12yy7pMFhSqgJD0uBDyBFROlX1Jr8YFre7DzVJSAs4wv8Pj4oFnu8jglGHr
         iS5w==;
        darn=lists.infradead.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=thingy.jp; s=google; t=1796892936; x=1797497736; darn=lists.infradead.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=zFVorOji8RLB6rNBHYWUvZADN59ceO8CDwUyickXtzo=;
        b=e+i7qDU1iFIDpY1srw/MaVFi1UNnsBSVcSugtPpcCWOGzjLZqJkT4CLWiC78pXLLLQ
         GA1crB47kAF3QNQqmTP2YJUByAtQXphu34n/IztEPvSywtPA0NCtESIfyiCOpAKfw4Kh
         xcxJCzT9ErJNQeB8gOPdJqBj2RxLiWFx7ruus=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796892936; x=1797497736;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=zFVorOji8RLB6rNBHYWUvZADN59ceO8CDwUyickXtzo=;
        b=sY5846HKDSygwcxXFLHdlWzAYHpw6ElIUGC3ict1YOiJ7BfJAQxpPaXGJVGDznTaqh
         Djy0OKt/J7CVUbppg/2bDyvB6OhMCqvwab2CDEIIu/5nESFck/yrSWLBba/23tKfmzgy
         +YZzDNfujanz1b/2cPsLFSnIEerW5DCHe+xrCw4XdxaFwMr4JkIiPjYpJCtSFFxcBr4n
         0YSlgE9UnDz8+FNBlmi61jDdWBeeSfX4Twi0GA68y7Ejkd8twaXh9GcRr6pyaX+yDsNs
         HGvYtzciDLEvSocAOXIGERkBzhyYk3juKcB8Ib0S51X28jaGsvQ97hYY5i0SJ9mL7p37
         FIug==
X-Forwarded-Encrypted: i=1; AL+hErFKoQ8XW3/8Ad8A6AnC/7Cd45yr7hWmKmvUyHGci23C2ckMSuQe+fvX2YiGHL2xQxCTctPq2VEz/2NMpzHBQj7V@lists.infradead.org
X-Gm-Message-State: APuU4Z83lhhp9wHIjI6ypPPufll08KMgq+IT3BxRIJTRFM9ZnV+K2i5I
	JE9iMG+vb4jNuDYeT0FjIgQ5HWdDE7o/wle+lc7M3eh3/uEkxxRnWZge0STr5NTOPwZShKkRHOv
	ieZO5LdH2hnMBo6iGiup8HRQzkQABC0Kt+XqbbRBNSg==
X-Gm-Gg: AZFdTZe3C1pQZ25e2JtQ3+qJ1UkwBW4B8lEe6B75r9p6bBxi4EaoU/GxfBEVPCV21l2
	WPXnbXex0ECpelnkFarMOCCGsz0SUkOAij8Tm3ZNwh2UsLdUwcNJSGW78mstI9v/6aX+ei5Zrh2
	2+vHC2OWV3EoPc/oaBIW5WM7F5Bqj+ghVsjCKesHPoFN9+Twoh1Boj9b5wvC31WAeSwcTL5s57O
	7xalzpAoNkPz267yKiPM9iEI7tvB1pthtt19E8HqZ+1k/GJiXEtLhdCTMyZfwtsmxGsU9sGzWhp
	x1TxFY+M4TC1NXfn9pM2xZroWSbdaLMbkp7cvNuDKPQytgw7BLhO/ZrcvTwvMqWFzPqPL2pS224
	C1hL8I9YuymwxCYoCOL1uoss1ExzNHTvBKAq07kmMdck76xys8CUga+RL5l8=
X-Received: by 2002:a05:701b:2815:b0:1b5:5fe5:78d1 with SMTP id
 a92af1059eb24-1b5fe8139f3mr4470019c88.11.1796892935717; Thu, 10 Dec 2026
 00:55:35 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261210085155.7-1-emfox@debian.org> <20261210085155.7-3-emfox@debian.org>
In-Reply-To: <20261210085155.7-3-emfox@debian.org>
From: Daniel Palmer <daniel@thingy.jp>
Date: Thu, 10 Dec 2026 17:55:24 +0900
X-Gm-Features: Aa3M54qMshVGg8XZkrUEsfMDx7NfHCZJuW9o6B8rETvXEc8cJievi-nQPdciHWk
Message-ID: <CAFr9PXn_ofCNYdMWqA731izLX4KmJH7i-yFSiZSxot2qRj_Jcg@mail.gmail.com>
Subject: Re: [PATCH 2/2] watchdog: mstar: add the M7642 watchdog
To: Emfox Zhou <emfox@debian.org>
Cc: Wim Van Sebroeck <wim@linux-watchdog.org>, Guenter Roeck <linux@roeck-us.net>, 
	Romain Perier <romain.perier@gmail.com>, Rob Herring <robh@kernel.org>, 
	Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>, linux-watchdog@vger.kernel.org, 
	linux-arm-kernel@lists.infradead.org, devicetree@vger.kernel.org, 
	linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261210_005536_939033_A27A8D9B 
X-CRM114-Status: UNSURE (   8.55  )
X-CRM114-Notice: Please train this message.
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
X-Spam-Status: No, score=-6.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Emfox,

On Thu, 10 Dec 2026 at 17:52, Emfox Zhou <emfox@debian.org> wrote:
> + *     0x00    byte, write 1 to load the counter
> + *     0x10    u16, timeout in ticks, low half
> + *     0x14    u16, timeout in ticks, high half

Looks a lot like:

drivers/watchdog/msc313e_wdt.c
The stuff we did manage to get mainlined so far is called msc313e
because that's the chip I was working on.

Thanks,

Daniel

