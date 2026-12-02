Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 97B1F606A322
	for <linux-arm-kernel@archiver.kernel.org>; Wed,  2 Dec 2026 16:26:07 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=kjUY48Qt;
	dkim=pass (2048-bit key) header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=EbWKXkr+
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Type:MIME-Version:
	Message-ID:Date:References:In-Reply-To:Subject:Cc:To:From:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=VejugpyDqxrzxPXA7gwWHlsvaeD3f2j6gtnT0B4JSAI=; b=kjUY48Qt/VU0exxNr+82+KgAtn
	VNp8U8ODdIVREiI/yTrKpSG8q63hDKig38OZ+ie7gGiH/N6UWMNvRMVXaL0nCqDIcDnPwwty6DF6b
	+DT8LzSKjhnCw81XC9dBiLSRjfaCjLphTQfrNRXd6RcH7uYIlCosPlXLKUs+2SyBUsg/68iGU8dfp
	3V4xzNs9GspQ+uCwTwmU50NI1CyYx1SaWmal7Qj/YzpntDFmjlKs1vW33PSnve3FFpmOBgbcnFZd0
	FlpoMKLT0F4JPRlVOuRewHALOy+at9nYhBVYermEL83j1OifopguhzztJWESRndSCMT9UAOGvDp/L
	811gMCbw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYmQa-0000000C0Mr-1IOV;
	Wed, 02 Dec 2026 15:39:28 +0000
Received: from mail-pf1-x42a.google.com ([2607:f8b0:4864:20::42a])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYmQT-0000000C0MW-3ySS
	for linux-arm-kernel@lists.infradead.org;
	Wed, 02 Dec 2026 15:39:27 +0000
Received: by mail-pf1-x42a.google.com with SMTP id d2e1a72fcca58-8b32bc605d9so6393368b3a.2
        for <linux-arm-kernel@lists.infradead.org>; Wed, 02 Dec 2026 07:39:21 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=baylibre.com; s=google; t=1796225961; x=1796830761; darn=lists.infradead.org;
        h=content-type:mime-version:message-id:date:references:in-reply-to
         :subject:cc:to:from:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=VejugpyDqxrzxPXA7gwWHlsvaeD3f2j6gtnT0B4JSAI=;
        b=EbWKXkr+Ct5rnfurq858Im/yTO2imdapYXwHIKRikoK56dSK/7VzHUqFiu12uYwJHj
         oowUVkx0YxPI2m5/tjl6hkTQb68U5/ZcfBCrzEtVceTlO/PcmkvaNN5tBlocvGtg8e8l
         0dOMmnPoPg7j/riYjAwOPH/NX4v+vm9Tl8FVAtY/ET+kcqzxt1aMB2i/5h89fjoEYiwJ
         7FcT3Ve6icoXjRaJUKdoJHnwOV3ABFERF8/oeCHRfjYizL5NGR3NzNpP9n0BnN9AHDso
         Bc0q2Y5/e1EAu+OIUqcq9thcOGDFMzQCsn5nEthFMXiBNioEIEAR4LoKNJ1Nxe16MRte
         jMSA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796225961; x=1796830761;
        h=content-type:mime-version:message-id:date:references:in-reply-to
         :subject:cc:to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=VejugpyDqxrzxPXA7gwWHlsvaeD3f2j6gtnT0B4JSAI=;
        b=nzi68PWt2hmXHge1vHTfio3G+tCfsZXoIpX1k/DZMGQLj3DFKzbziGRwhNHWU3PGtS
         WnEMkaWZbdnwRFawgba5G9G70SbgAKZPTVRXzyA3U42EfCie9MLS12YUCI7docTw9jQ8
         mpEGE6gHlG1ENf5wW/4g7J+HBCxhz7EgSmbEviZWQFsCQf+za0v1a/PaY5jzWTgh8xRe
         Q9dmlc0zHRCLfd6/Wzt81oslPhwozGfhSsLU0Yl4z2hiuCQd+Qzomfz7OfOTEXJXwuvT
         hs3x4Gnm7xMwxnOcoo4ltU0/0A/UWMU94KqgkZSCsXYeohHNPOEIL4eSO41Ac04V6N/U
         MvtQ==
X-Forwarded-Encrypted: i=1; AL+hErHU+MejefUPf5KcanwQWeUyNoHx0Kjuzp4iK25/tXq85AjBUUoSym8v2YsWpNOXwCix7IZFdCzQwAMuUCo8loBY@lists.infradead.org
X-Gm-Message-State: APuU4Z/dXASC1WO6BZL5uN0xkAgjra+ajD17uzSXRe7V13IHqQDLrj2r
	nA3YrO8yCW9K03inR4vcsxDQOxvoAAbD/KB2K1cIQVc9exdg0zzIS+T/e08nPmjVW5s=
X-Gm-Gg: AZFdTZe3MKVX2ziCNqARMHScEH62cBSFzuB8WavyMGsXqUI5rr9BOybpgS8YsNxfURo
	JeP3R9DL4D7z2KmkBsbwQ3D0HRSAUR2UI1pgczB2iB2vDWkOpFus2EOuwzYwsHewrfiPP9WAv1o
	Oh+8HkdfJy59SvRpdatn4EhQwtJf16w6y8/5MKHU0VFrEAhrjlO8gvUGFlfuZlcmt+OPBq/ouYs
	0X6uP5MUEwFEuyhHiNfz0fF4Iw+TBjzdkA8WqlRo5b7Tt64Wv27W3zvBiAyS4xOskBOSP2CWz8K
	3fr0HCKknBkHcMG5xB03Khhw/rTcYGv2/iuB30T+h8eM3RBn+K09J+atXpqGlMnHv28zm5F639b
	zZx6CUZfM3fXrGUXlIoOZp3wN8gz7JH5MlfRYzNY0YH/CVB2zgqmAlfq8dRfFbZQ735P0Ft3BO3
	piYhs0xbdmRRzRGJN2/knMoikViwoN2MTuprlrKV35+jeVJ49d70M/8MfY4EvO+cRWqmGUk4fKN
	CHDPRD7H56cONZJWrF38AYIpM4hQL1uDRrRwyfU7cAcHiaQ/75VvJbYrkiDtD8/c1oHRxqcxqnF
	B8P6XHN9AvfsH+WRzpwzX4dPzOA=
X-Received: by 2002:a05:6a20:244f:b0:3e0:c102:33d8 with SMTP id adf61e73a8af0-4014c253b58mr46364770637.56.1796225961088;
        Wed, 02 Dec 2026 07:39:21 -0800 (PST)
Received: from localhost ([71.212.200.170])
        by smtp.gmail.com with UTF8SMTPSA id d2e1a72fcca58-8c87343fe6csm22501802b3a.37.2026.12.02.07.39.20
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 02 Dec 2026 07:39:20 -0800 (PST)
From: Kevin Hilman <khilman@baylibre.com>
To: Andrew Goodbody <andrew.goodbody@linaro.org>, Ettore Chimenti
 <ettore.chimenti@linaro.org>
Cc: Andreas Kemnade <andreas@kemnade.info>, Christopher Obbard
 <chris.obbard@oss.qualcomm.com>, Roger Quadros <rogerq@kernel.org>, Aaro
 Koskinen <aaro.koskinen@iki.fi>, linux-omap@vger.kernel.org,
 devicetree@vger.kernel.org, linux-arm-kernel@lists.infradead.org
Subject: Re: [PATCH v3 8/9] ARM: dts: omap: dm8168-evm: Correct SD card pinmux
In-Reply-To: <662dd13c-1e75-4b2a-b80d-bb112560078f@linaro.org>
References: <20261102-patch-ektor5-dm8168-dts-v3-0-9bd6d1d128f2@linaro.org>
 <20261102-patch-ektor5-dm8168-dts-v3-8-9bd6d1d128f2@linaro.org>
 <20261201171619.4193809.khilman-81486b70ebc0@baylibre.com>
 <662dd13c-1e75-4b2a-b80d-bb112560078f@linaro.org>
Date: Wed, 02 Dec 2026 07:39:19 -0800
Message-ID: <7hpkvjofo8.fsf@baylibre.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261202_073922_277467_D6412AE7 
X-CRM114-Status: GOOD (  12.48  )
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
X-Spam-Status: No, score=-5.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Andrew Goodbody <andrew.goodbody@linaro.org> writes:

> On 02/12/2026 01:16, Kevin Hilman (TI) wrote:
>> Ettore Chimenti <ettore.chimenti@linaro.org> writes:
>> 
>>> From: Andrew Goodbody <andrew.goodbody@linaro.org>
>>>
>>> The SD card lines use external pullups and so the internal pullups need
>>> to be disabled so that they do not cause contention on the lines.
>>> This bug was revealed by correcting the effective bit mask of
>>> the pinctrl device. Use the correct macro for DM8168.
>>>
>>> Also fix typo in comment SD_DAT2->SD_DAT3.
>>>
>>> Fixes: 86800ffe84055 ("ARM: dts: omap: dm816x: Correct pinctrl register")
>> 
>> This commit id doesn't exist upstream; it was probably from a local
>> tree. The commit with this title is:
>> 
>>    158ecce9c32a ("ARM: dts: omap: dm816x: Correct pinctrl register")
>> 
>> which was merged for v7.1. I've applied the series with the Fixes: tag
>> updated to point there. Could you confirm that's the commit you meant?
>> 
>> Kevin
>
> Yes, that is correct. My apologies, I must have taken the the hash from 
> my working tree.

Thanks for confirming.  This series now queued up with that minor fixup.

Kevin


