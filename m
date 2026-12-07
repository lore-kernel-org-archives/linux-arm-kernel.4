Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F06EB606A330
	for <linux-arm-kernel@archiver.kernel.org>; Mon,  7 Dec 2026 20:13:25 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=J+49XfTJ;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=infradead.org header.i=@infradead.org header.a=rsa-sha256 header.s=casper.20170209 header.b=BqK9XUpe;
	dkim=pass (2048-bit key) header.d=tuxon.dev header.i=@tuxon.dev header.a=rsa-sha256 header.s=google header.b=pDYlsBTl
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:In-Reply-To:From:References:Cc:To:Subject:MIME-Version:Date:
	Message-ID:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=tJ5UuFxUMLB2XArg9yTybVgfHVSWm47bDoDb1cdPkMU=; b=J+49XfTJQqmWWd
	TFiax3HD8BKenZhel94fpYT5aBsXVQ0U8vE/KsOzvphwR4NHjHixK/0c4hpeKUn32hA6uqtvbdeSo
	Hi95VXpKSSTXXTrbywZ79l0hezVMXcxMjniVg5CHzz9a0xjDbBMvUbY6p53QdPswTLg9GndMz3wz4
	cJm+YTCF5Fdz1WcgfckbBvkT8vwDTuDTiJPpLR7pr7yyo426lFZtTHXoFmPPtulSGUsmLcjz639Ey
	t2n99lDUko/SHbyZwE7AivvcdSduEiIobsO9VZqIj6kPkTv5wDikM1f4qnYDLDFROHN8CamKP/PIl
	avb4UiHVFXRCRcGMD4aA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xaf5K-00000007BMJ-4BVb;
	Mon, 07 Dec 2026 20:13:19 +0000
Received: from casper.infradead.org ([2001:8b0:10b:1236::1])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xaf5J-00000007BLb-0MN7
	for linux-arm-kernel@bombadil.infradead.org;
	Mon, 07 Dec 2026 20:13:17 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=infradead.org; s=casper.20170209; h=Content-Transfer-Encoding:Content-Type:
	In-Reply-To:From:References:Cc:To:Subject:MIME-Version:Date:Message-ID:Sender
	:Reply-To:Content-ID:Content-Description;
	bh=tJ5UuFxUMLB2XArg9yTybVgfHVSWm47bDoDb1cdPkMU=; b=BqK9XUpeBAoSkMPoCUJEFzgHTw
	VxsybaXA3q9b6dRS7gDDM15g+0MQgyXzBVZD0fWrl00QXPUPpMDfC5V8nsjt+bXiKSBvTmDKNV4t1
	23D9QsGwBzaxCDTHc+WjRE4GN2uAB5fUjMp/xN1G208iIaN0/6vQ6VvNkuKP7+jG6Liolfykm7k58
	kLZMvvAL1Q3R4BkrHagfoHG3h2lMSaiDkOhHpAz3pA9Ie8ktSYwLR705tArbfRoshZy63a89juNd/
	I5KOAQo0dhkPht8FtGBC8pJcqeBMe+fh5woyg/8Y4YmQKKnEbdOrK0VyOgI7cy3cM4x5Cw5JyHrRc
	mdl+PhZQ==;
Received: from mail-wm1-x335.google.com ([2a00:1450:4864:20::335])
	by casper.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xaf5F-00000009qIv-2g7L
	for linux-arm-kernel@lists.infradead.org;
	Mon, 07 Dec 2026 20:13:15 +0000
Received: by mail-wm1-x335.google.com with SMTP id 5b1f17b1804b1-4bb64ef5a00so24572755e9.3
        for <linux-arm-kernel@lists.infradead.org>; Mon, 07 Dec 2026 12:13:12 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=tuxon.dev; s=google; t=1796674390; x=1797279190; darn=lists.infradead.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=tJ5UuFxUMLB2XArg9yTybVgfHVSWm47bDoDb1cdPkMU=;
        b=pDYlsBTlQi+FwMh7UMoEsHcxLtFNeZxyZSet1B/vzlxaQ77Y8tDFJmAh0wyu4FGF73
         6SQZCE1NqddN6qnG1NObn8hB3TLGQh02E0c0WyYakO9zxKaoWtIa7yH5dfVr6AXClF7M
         dT8RQMR6ZGtmWs+4bzcLhyJslUZyeuvRNPtsJ3omDPS083+OY1QLU4gIlIsZPoTqyTzs
         Vjr1glweDxDEi/W7g1mu6WjMfrcrmGSTUtYX4ja5IWqseHMr5iMl087RLZgxh+81Qd+C
         npG50UB7ppykDpc5+eIXAkpqYyw7ydvnYTuOCqMuw7J5j9lCUh/7+etZ26HtbIOCvs0W
         mQHg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796674390; x=1797279190;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=tJ5UuFxUMLB2XArg9yTybVgfHVSWm47bDoDb1cdPkMU=;
        b=IeEl1HSMCbQt90FLcmcO+hdtZaFhmhwEwcvGRUBUMLSabW8rkTOrVllJYrgvtIVrLR
         5VrU/Xwr2GiwTm6wigDWnPFBiL8FBRUzv/8jATjB4TsrRFOaZCMmF7c4iGYObPAKn8U3
         kIb8N3+w7n3Z9M58JgkkwNfJzvVUHvGEp/V/Ah2NzxB+SkWbk0HOnoyM0A5MnhVH8/Uf
         shV74YUf8eMG3wPLqjW1Kz+Egnso84RKT/3pVFfclT0GOE8iO66uFvyjh5UtQac28ypT
         Ahm2EpJ5FpajDiJr7lY68b3pL+vG5Qeqd1wgeo40Gpqol/6BHgfjQC7sWLaubZAAH4V5
         g0sA==
X-Forwarded-Encrypted: i=1; AL+hErGFFz1F/Z4hWS+nRLScHxk3buKkaIWFOKTn1bl1aZJ2fbAz4MLZyX4Cm0bREAHBie5LBUckX/abLWqz2LGQm9Sb@lists.infradead.org
X-Gm-Message-State: APuU4Z9iwzbs5D8YBr+PMEJHBCSyhmavdT5+zuAoNApFrdksARZhoLe5
	mgn2PccUObAfPGOf47L3ZN1A0081u3KwtX9Zj4uI61WohPbN0X84dWqPfjjdflIsjMg=
X-Gm-Gg: AZFdTZe6rGbCj5Q3grtubWiLoTMTKQ8N1ElquYgQYJ6WO70Kt/EMYlEgKJ3LTopTJit
	hC03BP4LvJjDSSvY9Ow486xkvWIfiDtJllg6aZ/yePiYI+PIjVGhLvMGzpi5yE1TeuNp4EPTiZN
	ytj/M93Z9tVS6IKXUQr7xZQDxFwrCgVjZrxYXQUQhVugxGXsNmXrYh+Ty9yuiQj+ZAuoNc8uJFp
	DE4jZ1B2gFRSg9fmo7GGLs5rhwImVSZihB1Rr2Y3uC7Gj7WhkJEpG3Pxt/eJnRCjz+PcILbBEtm
	wD8xFSv0zrhqrHlK2W7uNCTGJ5sQIfsAcsx33nIzUwFg+SxsFYyH8oeUPpqD9de06jp1yEWmc5D
	RonJCrC0gyFxto7qw2j4airMYku30LjSMxaq4CQtdquDPzn39/4N8CBpks3b/VfE/eXLdE5aU/k
	hrvjfbWTMCZcodv0OXYCF+2zBXYDbZ60NBEXZT+amGSGBfcY5mqlpNFCQd8WVxnTNOtgmh+DSc0
	93FagfUqh6yQzbjZ8QkXQYjjQutCMDuWFs7/DvuZTs5n7kX3PmrEEc/sBtIK4rdTmCpOmGroxzv
	3AF1WeOzZXTSlQ6UEXfLFW97Jxtp9Xx4+MA=
X-Received: by 2002:a05:600c:3543:b0:4a2:a9:ed5a with SMTP id 5b1f17b1804b1-4bbeb8cf033mr229142835e9.8.1796674389808;
        Mon, 07 Dec 2026 12:13:09 -0800 (PST)
Received: from [192.168.50.4] ([82.78.167.35])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4d174d08d42sm25323467f8f.55.2026.12.07.12.13.07
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 07 Dec 2026 12:13:09 -0800 (PST)
Message-ID: <59c8a7d6-0a8b-40b2-910b-493c913493f2@tuxon.dev>
Date: Mon, 7 Dec 2026 22:13:06 +0200
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v7 10/18] nvmem: microchip-otpc: add tag-based packet
 lookup
To: Varshini Rajendran <varshini.rajendran@microchip.com>,
 Jonathan Cameron <jic23@kernel.org>, Srinivas Kandagatla <srini@kernel.org>
Cc: Eugen Hristev <ehristev@kernel.org>, David Lechner
 <dlechner@baylibre.com>, =?UTF-8?Q?Nuno_S=C3=A1?= <nuno.sa@analog.com>,
 Andy Shevchenko <andy@kernel.org>, Rob Herring <robh@kernel.org>,
 Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley
 <conor+dt@kernel.org>, Nicolas Ferre <nicolas.ferre@microchip.com>,
 Alexandre Belloni <alexandre.belloni@bootlin.com>,
 linux-iio@vger.kernel.org, devicetree@vger.kernel.org,
 linux-arm-kernel@lists.infradead.org, linux-kernel@vger.kernel.org
References: <20261202070458.87970-1-varshini.rajendran@microchip.com>
 <20261202070458.87970-11-varshini.rajendran@microchip.com>
Content-Language: en-US
From: claudiu beznea <claudiu.beznea@tuxon.dev>
In-Reply-To: <20261202070458.87970-11-varshini.rajendran@microchip.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261207_201313_716075_313835CD 
X-CRM114-Status: GOOD (  12.43  )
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
	SPF_HELO_NONE,SPF_PASS,USER_AGENT_SANE_1 autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1



On 12/2/26 09:04, Varshini Rajendran wrote:
> Add support for accessing OTP packets by their tag which is a FourCC
> while preserving backward compatibility with the existing ID-based
> lookup.
> 
> The OTP memory layout can vary across devices and may change over time,
> making the packet ID approach unreliable when the memory map is not
> known in advance. The packet tag provides a reliable way to identify
> and access packets without prior knowledge of the OTP memory layout.
> 
> Two offset encodings are now supported:
>    1. Legacy ID-based: offset = OTP_PKT(id) = id * 4
>       Used in DT as: reg = <OTP_PKT(1) 76>;
>    2. TAG-based: offset = 4-byte ASCII packet tag (FourCC)
>       Used in DT as: reg = <0x41435354 0x4c>; (tag "ACST")
> 
> The driver resolves offsets matching valid legacy selectors (multiples
> of 4 within the packet count) through ID lookup, falling back to tag
> lookup for other valid values. This ensures existing device trees
> continue to work while enabling new tag-based access. During probe,
> packet meta data including the tag is read and cached.
> 
> The stride of the nvmem memory is set to 1 in order to support tag based
> offsets, comment in the header file is updated accordingly.
> 
> Signed-off-by: Varshini Rajendran<varshini.rajendran@microchip.com>

Reviewed-by: Claudiu Beznea <claudiu.beznea@kernel.org>

