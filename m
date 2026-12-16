Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E3DF1606A326
	for <linux-arm-kernel@archiver.kernel.org>; Wed, 16 Dec 2026 07:26:37 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=wEiYCrdf;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=rVg0M0fm
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Type:Cc:To:Subject:
	Message-ID:Date:From:In-Reply-To:References:MIME-Version:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=owkm3uTY8u09ft+Uz3PRsYVJEoSnbThMO0RvG/7tEGY=; b=wEiYCrdfYhPkvcnmOKBZ99DczO
	D1C2CMQCtzAtZqPdqYhhCqwZSCI/9AZfEjxxcFEzb8moqCG808I5SH36NgOnJvcnWcBIoWVNql/gA
	j4wMUjhSGTHTYbvGXeF4mGEboeM3InZwBZPBl5GgDMROPkY1dduAjq+eaCQG0lYMHpq+BfO5xNfYD
	OzB62yN9sQWUwEvk9LZqAy2hCizxkhelYn3GpV7U3iPZwfvfILzdAzmHsrlgxWAUWkzLl8Y6/H++r
	UTlDyw6qxFpWeBL+9hdpSFZ+VqSrAgPUqS4AMT8WeAo6Woj/VTo234Q782i/WJI99UbygEmxBl+c7
	fbGZfUjg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdjPB-0000000Cp8O-1sjs;
	Wed, 16 Dec 2026 07:26:29 +0000
Received: from mail-ot1-x32b.google.com ([2607:f8b0:4864:20::32b])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdjP8-0000000Cp84-3F90
	for linux-arm-kernel@lists.infradead.org;
	Wed, 16 Dec 2026 07:26:28 +0000
Received: by mail-ot1-x32b.google.com with SMTP id 46e09a7af769-8643d4fae53so681667a34.2
        for <linux-arm-kernel@lists.infradead.org>; Tue, 15 Dec 2026 23:26:26 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797405985; cv=none;
        d=google.com; s=arc-20260327;
        b=GQlBFYImVTCNpDtpt1L+6d0aONRvzG4wWJk86IPZhD4Xp1Soz0E6SL3aShAF5hISHq
         vt45LuJvs4+ejrUOW4QF8GTyXLZdf2DXJbVzOtgciWBBxUxab/yhGAmoMLQJc1UoTh4o
         y6cqp2Dl0oXarwX3OAByuOpQRi4JomPJiJYgf4+TTzd0SZf3t+2XgRWfjgu5oYk9Vwm5
         66fU2awADwZcR6f/xiFd1Y241IGuF4NG+n1eL+C5c2ZjWmIkdbdkGXO80WtyFzIkRAZY
         RzHxvLx8M1P5LaSACmEI93HdhsPktp3lWMYTH53exZnrdW0BzEVy0Rr2+mm9Q4plYqay
         emyQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=owkm3uTY8u09ft+Uz3PRsYVJEoSnbThMO0RvG/7tEGY=;
        fh=Tn5g3baML8nxfMeRuqK/DDS5Ww51DK3nv738E5/luwg=;
        b=F5nEMXQ53FTuhZucET/J3MoX1pfgMzKFjx8Y70FkhYeqnYaEby+wWZQYBLqm0FuF7q
         OVD3AsfNMSVkFc1FeUHFGXoZDg6BxjtyudxAik4OQSAGJjdJRIzfpvRxwN4WCRdixoMR
         cl10izJgI4zw6cIzsCSppwrP2yh12yLRRBSWK0vzGjRcRIphJa5A7vDN4OHkV3kWzFS0
         Glld4JGnDRQufHNrDd0KaLckPbDRk9sU89kXDGkUaRJE7va892Z7iH49qLahjD1dCbeF
         vTFS9sBHCSK9HyPoAMWYmLERv0qJ1Eq7MIfEZazYjlNKJcrzwrNJICfd+c4SDz2AxSoh
         B6QQ==;
        darn=lists.infradead.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797405985; x=1798010785; darn=lists.infradead.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=owkm3uTY8u09ft+Uz3PRsYVJEoSnbThMO0RvG/7tEGY=;
        b=rVg0M0fm7V8ZJgujSV+fcMLtyZvBKlKFOG18NkKPpjCZpyvYA82t1jlqDsfIEuQOib
         aLfvEamO57FQwY5B8y5sne0uD1kb7qRmkcTjbQFAnwmhPMoCENosJZtdO9/5cb4jaHdK
         XpuFqtrvSFCJbDBzy5UbDIog7qZeetcW+ZPtmOYtFjZsfNYHfNMFoVA70ARR1u0CRXfQ
         nIjPE38uZ5qx0Ny4lkrlWTCnEriR+hSFJ0y1QEuBKav1k0JNqSWBDNsbrKAVEpaP4XsQ
         PWIA12H3e4liMw+DJFDlgVKus7OoTZW8M/sXyBcNuAm6FjQAJIbtgrKm2fbWVl74ar8A
         0VBg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797405985; x=1798010785;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=owkm3uTY8u09ft+Uz3PRsYVJEoSnbThMO0RvG/7tEGY=;
        b=RSf/JwLca3OT3jvAC67ceW3QvT2pAM4+o8O90PKlO2oe/nCPtBiFaMsXdxWasSozzg
         l6+WtHe6iBrvKqtQ+heid/FWKNjysVoiZu9RMyTdKYTE4NRS6kjkK3E8Wb5xKc61l9RF
         ljWI9q2urgsT+op484sgts0j8AZXg5lcxFyrrOx3wTJRpSqNF2BUTfB84F28YN/0wwdo
         OzZhJ10KrygWjR6k5BFmaYtDlRe6dFEDlA6fZ/0EjUibnShJ+KfUz6DDJKRONQ1BCTvQ
         OhCJXhA3CDP5Co1AZa2WTFvGeY1ihB6DRo1rjTQ8Dn6+clanwWf4NK44Bhrd0rXkaPq3
         ZfgQ==
X-Forwarded-Encrypted: i=1; AL+hErFGVzFjesLCZilqwEp9v/ZIU5NlUT1r4rPq4UVOlJfGUdlayl2au91LVxvmuzxOeSDP47VOvc3POCtZvUL+cMuR@lists.infradead.org
X-Gm-Message-State: AB4q+uHMJy+wLtVsVmVYxAxY3oQyrl8TfTJe8e2s+WwDxWJyaVKfEaew
	kH+SBRTppjrxtNIqWlAUN61OpurkVIB+QwFEy/2RRVZcidQWTH1Ww7WUt9AO6JyBosuXtbDb8FJ
	Zh6SgLIwks3CXL28bP9dI7VzYSIxf/CE=
X-Gm-Gg: AZFdTZev5kd8hnnRy7Z/6r8wnFPc/wHwEaP9IbK/vwd4rHWBwsber+RiE057mOzf1aE
	P12razvhi1foJQ635fsvKZqTqJRYqKM9mO5efAO4XC4+TF1B1xzpJQsly0pn8VkWs1y/yZyqzUZ
	sStNQBI3b5W/9x/JexFNA9h26ROQrdPheX1aTRLM1Med1RYjkRfaPOSDCw7n5LCKjqYScnXcEXv
	Xcp3fX2rG9CGFUoRkyM94Gv8p3JGfmIaIbLJ48YrkvbEUqQaBkUqQ7EVOkZ0Fm68ayqGO5gOIMD
	SJliuc3rK4iijMMXXHVLtNe2r+HCtQUq37m7FTSuG+91z6U4OgS47LsJVNNFQs3eXmcWCwhbWQo
	dQdSWFkauKcPDnVgAWcxpdtZz7MsuN330JgdLMiovVhYrXGxP4U5J455dbaKfmeSsO9sZycNgz8
	TpiLF+IEAcG20DSRA5/tYIXOeHzBeXeLN9coTZOmn05owWaE0=
X-Received: by 2002:a05:6820:624:b0:716:d887:17c6 with SMTP id
 006d021491bc7-71fe49e348emr1237722eaf.10.1797405985413; Tue, 15 Dec 2026
 23:26:25 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261213113411.2139181-1-wafgo01@gmail.com> <CABOQOSW5NmM6i3NanagqRQgHJAoNK7hQjVaU80V4BTT9n8f7yg@mail.gmail.com>
 <20261214072718.2754386-1-wafgo01@gmail.com>
In-Reply-To: <20261214072718.2754386-1-wafgo01@gmail.com>
From: Jie Feng <hjf3108@gmail.com>
Date: Tue, 15 Dec 2026 23:25:49 -0800
X-Gm-Features: Aa3M54pc4W8EoWKY5mDSy1pKeTuoE12sH01r_B4LXwVFs6D4fPM5_3fp5nBHMJI
Message-ID: <CABOQOSUQ4Kd4nuE=zg-kZBw_NrmakvGDr8Vk1N-U53nrcmJBPw@mail.gmail.com>
Subject: Re: [RFC PATCH 00/25] wifi: brcmax: Add driver for the BCM47622
 802.11ax MAC
To: Wadim Mueller <wafgo01@gmail.com>
Cc: linux-wireless@vger.kernel.org, 
	Arend van Spriel <arend.vanspriel@broadcom.com>, =?UTF-8?B?UmFmYcWCIE1pxYJlY2tp?= <zajec5@gmail.com>, 
	Johannes Berg <johannes@sipsolutions.net>, Ulf Hansson <ulfh@kernel.org>, 
	Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>, 
	Florian Fainelli <florian.fainelli@broadcom.com>, William Zhang <william.zhang@broadcom.com>, 
	Anand Gore <anand.gore@broadcom.com>, Kursad Oney <kursad.oney@broadcom.com>, 
	bcm-kernel-feedback-list@broadcom.com, brcm80211@lists.linux.dev, 
	brcm80211-dev-list.pdl@broadcom.com, linux-pm@vger.kernel.org, 
	devicetree@vger.kernel.org, linux-arm-kernel@lists.infradead.org, 
	linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261215_232626_839109_6D6867DD 
X-CRM114-Status: GOOD (  26.47  )
X-Spam-Score: -1.9 (-)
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
X-Spam-Status: No, score=-8.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,
	MENTIONS_GIT_HOSTING,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Sun, 13 Dec 2026 at 23:27, Wadim Mueller <wafgo01@gmail.com> wrote:
>
> Hi Jie,
>
> On Sun, Dec 13, 2026 at 12:38:17PM -0800, Jie Feng wrote:
> > I have something similar, but completely clean room, not sure if
> > disassembly is going to be a problem.
>
> It is not a two-team clean room. I read the disassembly of wl.ko and
> compared with register dumps of the running vendor driver. I did not
> use vendor source code. If this is a problem for upstream, I want to
> know it early, so maintainers please say so.
>
> > Very big patch, recommend splitting it into:
> >
> > 1. pmb support
> > 2. bcma support
> > 3. small wifi driver.
>
> Agreed. v2 will be three series: bcm-pmb, bcma (with the brcm,bus-axi
> binding), and the driver as RFC with the DT nodes.
>
> > - I have set of patches in
> > https://github.com/openwrt/openwrt/pull/27323/changes/4d3fd7e6dee27e214276e145f0f855e48d082869
>
> I looked at them. We fix the same three things (revision >= 128, slave
> port at 0, window translation), only the code is different. Mine also
> resets the second master wrapper and pulses FGC for d11 rev 128-132,
> the 802.11 core needs both here. Two bcma series for the same fix make
> no sense. Do you plan to send yours to wireless-next soon? Then I can
> rebase on yours and send only the wrapper and FGC parts on top.
> Otherwise I send mine and Cc you. Which way do you prefer?
Doesn't make sense to have two people send it. You can add my
signed-off-by for the patches I put on openwrt.

> For PMB I extend the existing bcm-pmb driver (PMC3 keyhole for the
> two WLAN domains). Your bcmbca-pmb in OpenWrt is a different driver,
> so I keep the mainline one unless the pmdomain people want something
> else.
>
> > Naming wise, it doesn't use brcmutil and the structure looks very
> > b43-like, recommend putting it out of brcm80211, and beside b43, maybe
> > change the name to b67 like b43?
>
> Fine with me, I have no strong opinion. I keep brcmax for v2 and
> rename/move it when Arend or Johannes say where it should go.
>
> Thanks,
> Wadim

