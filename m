Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EC462606A323
	for <linux-arm-kernel@archiver.kernel.org>; Sun, 29 Nov 2026 04:03:24 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=bMGPU+Aj;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=criaADw6
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Type:Cc:To:Subject:
	Message-ID:Date:From:In-Reply-To:References:MIME-Version:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=fmpuwKvTEvz25eiKUujf6BSUV+Guj9Y/qJwb4i9yR2k=; b=bMGPU+AjOu6S7fxn4w8I+5/8CM
	5C0LHLPOmFKIhhsTBlQVFtraZ4ZFntBOyKSuNt+VR1KY87FXm2GqgBmXJs4zLV72W3WgwR3fBBC8+
	Uhu4H5aXPCH0zi8UPtbB8VI1jP7Aoct6Fko6o4I9JBKGAKDMuSty7XGYc4GvhAP5k/YZWXmMuP8Jj
	p0IThhDblzxasa8f7tePqdnVC8VRxVkK0IbswE4+Na7/u29eTi7xBjjnvl08HtZJWAiqMtTIT4fw6
	3z+/aKXZgK6RrAXi3Dp+6BUhvLqBa+yXuGPwXS9gQeYNQifAjHyec9i+eMjvsXTW5KbcOK9+bM/82
	vflWmsaQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xXW8D-00000001Yl4-2Umb;
	Sun, 29 Nov 2026 04:03:17 +0000
Received: from mail-yx1-xb130.google.com ([2607:f8b0:4864:20::b130])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xXW8B-00000001Ykj-1DXU
	for linux-arm-kernel@lists.infradead.org;
	Sun, 29 Nov 2026 04:03:16 +0000
Received: by mail-yx1-xb130.google.com with SMTP id 956f58d0204a3-67db35e7953so9159041d50.0
        for <linux-arm-kernel@lists.infradead.org>; Sat, 28 Nov 2026 20:03:14 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1795924994; cv=none;
        d=google.com; s=arc-20260327;
        b=VkRG2xsFpx2gdcvjmGwINxdzQ2vYxR77Yx9c9Q2/P55wbwTH4N+q2kiWh8Q4CqR9l+
         fFl9197bgIYhycIur+SBBU+/hvMJbaAzdb+ivQ3aR480AwZ56p8n8C3MG4W1ecw/BwI7
         lQPE8m4bA3UodhcCz3GfUmEV+Pnu4Jl4PrZ11zTi4yKFXA/TNdOcxCZMO65NHRZIyEcC
         CBobEJ72eDbOPos7qE/d9O30cdz+madnbF6Vvwkd4/lg9UDZ5F/L6CzadN9IYNyfkeri
         ycigun2AKiOrgdbefqFDAzcwV23VDqKiATQMsV7pTo3jixYjzPg2v/1Grv4zH1ra/kEP
         mD8g==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=fmpuwKvTEvz25eiKUujf6BSUV+Guj9Y/qJwb4i9yR2k=;
        fh=XRDwVfDfxdNMkC6jNP09DKyaXVmb/B8IVE1DXA6u5a4=;
        b=Pb041JTl4xfJUKWtxWXF9764LKP3ffsZBNdj8GtKDWoxTdtmErsILxeS8cVEuO4JFZ
         NDLOqlM8nQt8I4fZJ/aSKlMdBY7ca6W0Cc8xXceqjcFczl1lEeQZSvYzvbnQ03zs23/0
         C+1mDXZOA1S1GbmyZjoKssbSnHxPPfWcLS6J4czQcyXbk9C1wrYoTqvICf62m50fDSCE
         g7vzMf9cmgmcv3ofPIGP9Bq400QICtv5SM5GaLsUtAzVwdgdvhqj+cIeDntg5zq3fkWO
         UxpVNlhuNs2z5KDrcEPod0vIo2NPPLUpZEUTW7tU4EjsnPuOrvy1s03wrS74GVR5PGhL
         dg/Q==;
        darn=lists.infradead.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1795924994; x=1796529794; darn=lists.infradead.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=fmpuwKvTEvz25eiKUujf6BSUV+Guj9Y/qJwb4i9yR2k=;
        b=criaADw6iNsulynijJPXUwDqJvU5u8DJvUFpiHxaUgm3f5YGIGuhomXTeFN2GQKWJz
         da9blZVNmkZm8zQHUaLMT4fu4pa+ZdGFIz8cHJrV/241lJm7YmjthG9v8mxzQ0064S3f
         iIRgoi3U1TdkEY1sJ00yrlzectAqXVSjj6aqUfw0OE1ZQEDI1dvflpWjdUmgzR/dYItM
         mJstHvYfo33hmu16yO5CB6wQgFrrUdPGo2Og3SCm5DXNegToxm8FpFd9TItG0qqRQB/0
         f9QPlDG3lwHt9IraJC6RtL3hHzMwgvQW5i9iDWw2HMr1bonQZxK71IWj+kQN9of7xLo1
         ymfA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1795924994; x=1796529794;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=fmpuwKvTEvz25eiKUujf6BSUV+Guj9Y/qJwb4i9yR2k=;
        b=noakQHFjr7I7122ftAsoUz7Tm9ECXB48b7OLarmPZygOoJlgXl6j1uXwc3dsfs8Vzj
         5s+jjFjyu8y2lTyN85KHzkEqFX/qZNgocv7Or5a1NSlY1BS7VacoDdl2fvLCfvZKWwm3
         HZukvJLf1XWu7RLl/8+h8p2AIpCZN3S0xH30dz6eifQ6yaMJ/3S/JlpqzUdp4vK/frZg
         0is7Uvv3ZRS3FcsvqeDb5oewIj6YmRet6Fm/HkhF/jlY1NqG65pTdrS8Bn2k1tntQMUg
         Jn8IISiIOlsJPh2rtT5iRG7A1+8BAai9CXqN4Jh8BdxqfJpdHLSCIJi7D7jJiEVFS97r
         w3RA==
X-Forwarded-Encrypted: i=1; AL+hErG2dmxidFYCe4P/m3UiM7+A2XStZGn8UCzVe2OvQJI5PHbZpOWv8XaE06/X/ybc5Z2UrK5pOJLuTVGLik8LPmJg@lists.infradead.org
X-Gm-Message-State: APuU4Z8T03Z6Ezq0idi61TacYVQxdYNoSdL6AoQUgfN5AhAZrlGYkei2
	pv1Y8xsgnnZNR/x3oGhS/0bsxEY8UHAqgQ42JD/MqHqzmW7DGzE8BsT3LkGB30vqZi4X/eID7HQ
	+WX/itvmtFDMTiCUWBhB6mC94yFhsHQ==
X-Gm-Gg: AZFdTZdEcFoikLayalJYT3DuFsPHvNjqOxc2wwHfo2Ggp4cdjZW4Qa7al0DVLtr2uKK
	Xl2wRD9ZdxN6YjlZlCC6Z0/NP8I1s66U5NcEwMjDfALH0H+Byh0iTvaX7j/YA+qZ3AVEoqkrD9y
	CMyYQVHKxV0i2LkR7DgIZ32b7e8cKClV4yQ8c9/gCVo1/zqLIi/J9j7+rOH7aZPnPBZvh+Ascaz
	hkhCnbzyHvwBITYzVK1cNr7WVV3AKTgBSeLbFlzOivn3FKi7KA+7IgBR1i16lCYV9Te+VmqQYnm
	Fd8HHJxa0rOSkdR1sOzH/G9qz58ZVdVn1hzsQzaEtDNV3Cn0ciFPGB57W/PYskZTac+9zLWLiH3
	r3fiEtlmHLy/zXfcgzkXqUnU5olJJ4GzWI7anwkkosJWXuFURCyeKdfiYQrrmEDiJ9VCkQJlKA8
	ovjVEfrKQGgHpk708=
X-Received: by 2002:a05:690c:29a:b0:8b3:5b88:a20a with SMTP id
 00721157ae682-8b5204a9987mr108562607b3.61.1795924993762; Sat, 28 Nov 2026
 20:03:13 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261120-k5c-dt-v1-v1-0-d9681df67bc0@gmail.com>
 <20261120-k5c-dt-v1-v1-4-d9681df67bc0@gmail.com> <0750993c-1f37-46e1-884d-a4d2cffc76f7@arm.com>
In-Reply-To: <0750993c-1f37-46e1-884d-a4d2cffc76f7@arm.com>
From: Rajan Yadav <rajanyadav0307@gmail.com>
Date: Sat, 28 Nov 2026 22:03:02 -0600
X-Gm-Features: Aa3M54pUVWp2uJSrFhJnDH-vFpv1JD6XEgQB4yfyaYTyJSla-XCJ4kgDGrXaJTo
Message-ID: <CANxy8yTMfgoJXdqK+FY4kyZzv4M4y-5Bi4G=iRj9XVfd-ZpGRw@mail.gmail.com>
Subject: Re: [PATCH 4/4] arm64: dts: allwinner: a133: Add KickPi K5C
To: Andre Przywara <andre.przywara@arm.com>
Cc: Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
	Conor Dooley <conor+dt@kernel.org>, Chen-Yu Tsai <wens@kernel.org>, 
	Jernej Skrabec <jernej.skrabec@gmail.com>, Samuel Holland <samuel@sholland.org>, 
	Maxime Ripard <mripard@kernel.org>, devicetree@vger.kernel.org, 
	linux-kernel@vger.kernel.org, linux-arm-kernel@lists.infradead.org, 
	linux-sunxi@lists.linux.dev, Paul Kocialkowski <paulk@sys-base.io>
Content-Type: text/plain; charset="UTF-8"
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261128_200315_361624_C135C39D 
X-CRM114-Status: GOOD (  23.12  )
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
X-Spam-Status: No, score=-2.9 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Andre,

On Thu, Nov 26, 2026 at 01:05:26AM +0000, Andre Przywara wrote:
>> Mainline has no binding for the AXP707. Its chip ID register reads 0x51,
>> which U-Boot's AXP803 code accepts, it works with the AXP803 driver, and
>> the vendor device tree also describes it as an AXP803, so the PMIC node
>> uses the AXP803 compatible.
>
> ... as on every other A133 board, so please drop the lengthy explanation.

Agreed, dropped in v2.

>> Not described yet:
>> - Ethernet: the board has a Maxio MAE0621A PHY, which needs a driver
>>   that is not in mainline yet
>
> Is that so? In the v1.3 schematic that I am looking at, it shows a
> Realtek RTL 8211F, and also the board pictures on the KickPi website
> clearly show a Realtek logo on the chip next to the magnetics and the
> Ethernet socket.
> So what is going on here?

My board's PHY at MDIO address 0 reads ID 0x7b744411;
a Maxio MAE0621A-Q2C. I even checked the V1.3 schematic
shows RTL8211F. I believe on my board the part was substituted;
other boards may have the Realtek.

> And besides, even if you have a Maxio PHY: how is this clocked? Does it
> have an external crystal oscillator? Or is it clocked via some PWM /
> clock fanout pin from the SoC? Only in the latter case you need the PHY
> driver, with a crystal it should work with the generic clause22
> compatible string. Once we get a driver, the code will auto-detect the
> PHY ID and use that driver, for a potentially improved feature set.

The schematic shows a 25 MHz crystal on the PHY's XTAL pins,
and the SoC doesn't clock the PHY (the EMAC-25M gate is off,
and PH13 is used for the RTC's I2C). With "ethernet-phy-ieee802.3-c22"
and the reset on the MDIO bus; auto-detection works.
With the generic PHY driver, the MAC failed to reset
("Failed to reset the dma") on 3 of 3 cold boots.
Debugging showed that after power-on, page 0xd92 register
2 reads 0x210a. Clearing bit 8 alone (0x200a, the value U-Boot's maxio.c
writes as "clock mode: crystal") fixes it, on 3 of 3 cold boots.
So even with a crystal, the generic driver is not enough on this -Q2C:
a driver has to clear this bit.

The updates are out with v2.

https://lore.kernel.org/all/20261128-k5c-dt-v1-v2-0-eac2647049cd@gmail.com/

Thanks,
Rajan

