Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 74788606A325
	for <linux-arm-kernel@archiver.kernel.org>; Wed,  2 Dec 2026 09:31:21 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=J1G48sjP;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=wENPemuJ
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:In-Reply-To:From:References:Cc:To:Subject:MIME-Version:Date:
	Message-ID:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=cvYeCuqBkhYNmJYta1M3MrhAshD+hb4z4tNknez+vCM=; b=J1G48sjPQbFWiB
	ejmyWh3re37TiPIotp164PeyvZp1X+lm0XrCDh3gJ4tO2boWDxG2U7gdTE4r8M1vsZYAu6sPb/MdX
	ZpmYz9yEgBqWLqaLfRxdLB3QKRq1Y9QNZ6rfwtXRD4UE3ByCKf1Auy/UPZ6Bg/BasmR7+pvLKn14h
	sXZb/luiIPonGrHhXmOqp98VRutycAQLna1Q1bG8pfsri7g0FfGpNrRtBVTrY09Z62DE2ghkIVeJJ
	YPKGvJ2+ojYocvYchlSu/jGnwnh+6ORLYeN1mjcZgKBshq9gyeBNODbhGQUCq7sHvZeeNhAGWJXpC
	siCaqqzwN+jqZeWDOk6w==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYgfz-0000000Aq1s-0Wln;
	Wed, 02 Dec 2026 09:30:59 +0000
Received: from mail-wr1-x430.google.com ([2a00:1450:4864:20::430])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYgfw-0000000Aq0l-2HFz
	for linux-arm-kernel@lists.infradead.org;
	Wed, 02 Dec 2026 09:30:57 +0000
Received: by mail-wr1-x430.google.com with SMTP id ffacd0b85a97d-490d59c3edaso8749590f8f.1
        for <linux-arm-kernel@lists.infradead.org>; Wed, 02 Dec 2026 01:30:55 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796203854; x=1796808654; darn=lists.infradead.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=cvYeCuqBkhYNmJYta1M3MrhAshD+hb4z4tNknez+vCM=;
        b=wENPemuJYG1Skcq+atGLcoy1gfEffVup5ddsA2P1y//pYIlAYLuTdUDp/WVkdrvOqB
         Lafwgzbpb0TX5n2DFdhTfg1vAc/ek02mB6PemkvKuYM08FpLW96Jd9BLy8P31y7x8g1A
         8tkkAFwTOElqQf0VXjzljZpWZEBJURfQpQtksSGmoEe0HGX/B8mPY/ZrW1/LgFqm5eQm
         5XlPD/vUCrzJe0+rLzzg/n1FLTdJfPd6T7fLTFhFaXjtaaBgGB7OKunuXZ3y0wCgtWCF
         ZcXNcTXG82o1Z6uB7kFOsaVdwUrg1eOPlNNU9/hG7Ti8VwwmnmQmPVdz/usVVlSn8Jtw
         r4Vg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796203854; x=1796808654;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=cvYeCuqBkhYNmJYta1M3MrhAshD+hb4z4tNknez+vCM=;
        b=d1DTY0CD/oCtcVG/O4rmIZCZLpOe+uX2aGC1yJNAZlIB647az+RFpuj4kzKFh8GR+r
         plNcEt+XqN+cum4zU2M36CaSahVHVWUYAzW6NM8pAsBSujJsfW4zG8skoG3NEsAopYLD
         lBM3KTzbXGvqAcLxgBJ2ZWdDF1OxEr9qRZG98mK1l562BEOpDs7ZMakQIpiQEBtbN/N4
         ykq/TDlQTOQSUOthVr1ZyupQsW/5tap0qbU8rBAYggVdBSLOohsAavUFcXwqysajFnhm
         g+YHl+BJnvh4b3ghkZb1pMiqGPLehuKcKvDTMYr/9aADCOmhQXv2cK5nEjyvLck/nnQz
         gMQQ==
X-Forwarded-Encrypted: i=1; AL+hErHzNN+CUVlXP6g5LKnkbCoQvO6XsB46g+G4VMIxtLJ7JR4pfC4BGlIM6j9Hs2QrdAs/vij4OBgcpUiRCzWB5txK@lists.infradead.org
X-Gm-Message-State: APuU4Z//NVgRdlhG9GFnKPBRyFnRHJxOgvl8XjyCnKuzFJhKnMA93IRt
	Aawv1e3L9+PHmmsyMQWvkJrsgzsiMFsGQd7k/brgKVWA+2/qVlNuvfYW
X-Gm-Gg: AZFdTZcYqPMayedGxl8KczgkLy7R4FpV7O1FIPQNtCjbeXdqG5aVDskALQq3loiqdut
	o1K8z3es/xaaIAiNmYCB+2f9P8fHgE2/i0axchaO1XsYTse3kUPFWddrfRgzKIuVJODDNXpMvG5
	VeoyzIvLgACbbhQPqXEQGqDwKRMo12h4+OgMddDeXhPojYbWPrtb5l8xYzRM2fFnvU6RdvJ5NqQ
	LK9qWFGszjvmlnfuZjakyza7rZd2tg8adkRmQU78YRNslsr9pPWkamHC+wTV6qWluz+wsfMQTIy
	uSSp4hO3RhX6jG14He7hElSeH9nKj7q7cFg4OoDXWi/Bpns1RysSZI9CJhVW9nlOs0MXCTJqA1/
	rsDTQuXNdw61hptWS5xOHn5IRLqaYzgySm4CP5P1u1lQYjaNqYG0JoT+GQRwl3aZtMdYY8IAreI
	rXqJZISTGoX08QR+2Jiiy8rtYLzsywdwWj2BQb6t+N5hNgnTDNeKIA84p2DYjdmEI60DgR3g1xQ
	TG0rFYeD+RxCEzO6t2uGR1QSm/gEMnhauzzpPiB255zG4yQBxAG77Li7VcANf8Qu387DuOTC5D8
	8lDRkCoizfMD3MUj5/qJI6UboyqcE65Ke+63jKo5xZRENzIZIWSnBv23aj9oDPbtYGbVzyr0b51
	obUkjjGBtDy7KbYTSP1UvnAgVz8B7A6m8Ib9hyA==
X-Received: by 2002:a05:6000:4310:b0:4a9:6c58:178a with SMTP id ffacd0b85a97d-4aa55bfeb43mr87422072f8f.12.1796203853485;
        Wed, 02 Dec 2026 01:30:53 -0800 (PST)
Received: from [192.168.15.3] (83.8.143.7.ipv4.supernova.orange.pl. [83.8.143.7])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4b33a596f9csm43899444f8f.12.2026.12.02.01.30.52
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Wed, 02 Dec 2026 01:30:53 -0800 (PST)
Message-ID: <2138a3e2-51dd-4c16-a6ff-a8f5a58a9ce9@gmail.com>
Date: Wed, 2 Dec 2026 10:30:52 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v3 00/22] ARM: dts: BCM5301X: describe switches and use
 gmac2 as the CPU port
To: Rosen Penev <rosenp@gmail.com>,
 Florian Fainelli <florian.fainelli@broadcom.com>,
 Hauke Mehrtens <hauke@hauke-m.de>, Rob Herring <robh@kernel.org>,
 Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>
Cc: Broadcom internal kernel review list
 <bcm-kernel-feedback-list@broadcom.com>, =?UTF-8?B?UmFmYcWCIE1pxYJlY2tp?=
 <rafal@milecki.pl>, linux-arm-kernel@lists.infradead.org,
 devicetree@vger.kernel.org
References: <20261121002603.25254-1-rosenp@gmail.com>
Content-Language: en-US
From: =?UTF-8?B?UmFmYcWCIE1pxYJlY2tp?= <zajec5@gmail.com>
In-Reply-To: <20261121002603.25254-1-rosenp@gmail.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261202_013056_581241_34CA4F78 
X-CRM114-Status: GOOD (  10.39  )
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
X-Spam-Status: No, score=-4.3 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS,USER_AGENT_SANE_1 autolearn=no
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

W dniu 21.11.2026 o 01:25, Rosen Penev pisze:
> This series describes the switch on fourteen more BCM5301X boards, makes
> switch port 8 / gmac2 the CPU port on the single-CPU-port boards whose
> MAC address can be assigned to gmac2, and disables the GMACs that a
> board does not use.

I'm sorry for joining so late for review process.

I sent replies to few patches but those incorrect things I pointed out
are present in almost every patch. I see Florian picked those already
but I'd really vote for working on V4 if possible. If not, at least
dropping 21/22 and 22/22 for now as those interact a lot with all
those messy DTS parts.

