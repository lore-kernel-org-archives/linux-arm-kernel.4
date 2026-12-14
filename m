Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BA97C606A31D
	for <linux-arm-kernel@archiver.kernel.org>; Mon, 14 Dec 2026 20:29:12 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=HpL61z87;
	dkim=pass (2048-bit key) header.d=tuxon.dev header.i=@tuxon.dev header.a=rsa-sha256 header.s=google header.b=jtpOMUL2
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:In-Reply-To:From:References:Cc:To:Subject:MIME-Version:Date:
	Message-ID:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=3jUy27KikgBOXQ4wGCZUVdFWevGM9ZuuZg/8VE2Ltdg=; b=HpL61z87Ch54zE
	TQLjL+Ee67qnqzFEFTN2csjHFEH0jJ9j1y7KJxzXJDEkNXu0Yq4T1GjNEFjhoWewUghyQKQxA/SUq
	lW2wIelYunpM2Q+jt07y5ON0l51CNzCx7RNHEWCWilxVSi8+ulgR2p24xjnjD21GQS6JseHSQRqMa
	DoMmAijXwQ/oSR1TYa+n98qoqJ5V39tnhcB1azWE4KncP59Rsdwi9RigxablSnGRRdLR26tDeyoUl
	n0Mv2f0S/rmmwX948LwQkVISlSISi5rx+Y1KJM6PHo1YEL1BR3ZwpOsj+g7hWGzrl5kM7O8mVJjCp
	svmpr6gwth1wg1p9JHHw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdCfS-00000008qSo-2oeq;
	Mon, 14 Dec 2026 20:29:06 +0000
Received: from mail-wr1-x434.google.com ([2a00:1450:4864:20::434])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdCfL-00000008qPp-04c4
	for linux-arm-kernel@lists.infradead.org;
	Mon, 14 Dec 2026 20:29:00 +0000
Received: by mail-wr1-x434.google.com with SMTP id ffacd0b85a97d-48dee593f18so2611768f8f.3
        for <linux-arm-kernel@lists.infradead.org>; Mon, 14 Dec 2026 12:28:57 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=tuxon.dev; s=google; t=1797280136; x=1797884936; darn=lists.infradead.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=3jUy27KikgBOXQ4wGCZUVdFWevGM9ZuuZg/8VE2Ltdg=;
        b=jtpOMUL2yEw4p3LNLHdlH+e8vBWvis2vjX0nEUHLgvNaJf4+2eOjK+vIrc4E5To2D9
         1f8GXWxMn6FWIN6JvJobkvx/vfvouQaeqllzuNSKHZ7xLXlIW9cprkmxXAxXZB9bu0qP
         woqOvcva2UUDG6DEKrDMZ6Mt1OvYHHhhyCMEjLyQa8VbzBTRNbn3BxwVVBp8bly3EV99
         dT7WUux79gkuQIIY0W7qAFgL1KMCW/Sib6Xb5tOWn9lWrmKoscYWWTWNNnSWFmtC/I12
         SnmiCMjltVXowUJDinTpdCTheAYkjEM9xHEf3+7p3SiBJcsH5kFp7e1fFRKWHyPiLgwS
         R5nw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797280136; x=1797884936;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=3jUy27KikgBOXQ4wGCZUVdFWevGM9ZuuZg/8VE2Ltdg=;
        b=nXoec27Ybr2koixcYdvJIJSAlB/n8tCYdueLOPkQ+cssPYO6LQfYEnb6h9O3KA/DcZ
         m/CV8kg9w+VL4T0tqIKEFhz/L1O1w7bohrm7IFoe5yAjwcLfmJyGrYGBRXHO1yYpIKYx
         dh2RH3xfrKzvVhBVATUj51v8xDCcibLeCCS9FXs0IkUPriRhrYDDpU9Ejm/w+P3SXseI
         s112NYkO9QEzaXrYOxzPB7VWguL+ENGNxQa+w/4ZTSunbuVnKJiGL09IjFDTbI5H2N0q
         n4em1G5h99uXQYo3MBXxUYdA7/jsgmaAkCer1T+p6jzCiOsceNP4v6930KTwrjogce/7
         DeXw==
X-Forwarded-Encrypted: i=1; AL+hErGYKbB0pQEEll+RUUmp2RnjxC0yC004uvtzAbrir2iOdrWJRK3hMxMsIwdE+sY6Vz0r4tQSIOiryB4l2w/7wX9X@lists.infradead.org
X-Gm-Message-State: AB4q+uGB2utmnfOhPOthL+7gdDtFfaHNIEhjBnFyOMTJy49EinLD07hQ
	h4sr5ualaVgtNtgpCQvslLonIOX6HzWgp/EHdfkbG+v3KaVKJfe8O/7FU1JHxIBkdWeF6yU//Zz
	l10pD
X-Gm-Gg: AZFdTZeSD6ncVxiycu52Povod6DOhLQK3PyM9ffCJYtCXUjNLo9R5iTmIeQ/PpOkaHB
	lBY+aanzddLCmhDwz0R3XrHP6vs7JHrwN8/8BjW9vCVmGsPZZB3J8mvj6dW6HFER+a9ze0et/t8
	fomPfoev54zcOuNc3EZqZFUVcg3goWNNR1BblLURCTuZJnk2e5wuZ7N1LWqPZN5swEJTz4kk2jn
	OKwqAJhWEFMYxZsGO+6jInlau6h+mRobVXtqAgXyRtbQDk5JeODDu75XpMdKN/PL9XYeDoAghqN
	MlPMrAQ01S1E3bbKM0zti/JgWUB9BJlAzr1hUmG4qnzvzFQCgGR5bSRbjphvd4jjBUdoV5ILARO
	VJy1uggdW70nSEudA4u/8xinsQucQQFjg2Aof2Nbz7aEKLVB8u1u44uq38eiFRF55wkiu99gSOl
	lDdigw28mxak7fi9JtvcoM0fcqLFbmdksctRHZDV2aj19B10OsDP3wPacw+o9Gd4V/doctbNsEV
	l/ZVcLfvi4MHyA9dC44e30K4ZfjXUqFWMLtmzGBsIDUmlTlyG1GeOa3PGjkZQQRbwFaaZKl0Oon
	ZOa9ycoXO8amLHQDIsCULGkEL7i9nJAJwmYEkqs=
X-Received: by 2002:a05:6000:2f81:b0:48d:f99d:a0d2 with SMTP id ffacd0b85a97d-4e558334788mr13095857f8f.15.1797280136553;
        Mon, 14 Dec 2026 12:28:56 -0800 (PST)
Received: from [192.168.50.4] ([82.78.167.250])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e904788581sm181566f8f.46.2026.12.14.12.28.54
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 14 Dec 2026 12:28:55 -0800 (PST)
Message-ID: <66bc1709-57ce-4347-8e02-4e8d25add850@tuxon.dev>
Date: Mon, 14 Dec 2026 22:28:53 +0200
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v5 05/16] clk: at91: Allow enabling main_rc_osc through DT
To: Alexander Dahl <ada@thorsis.com>
Cc: Nicolas Ferre <nicolas.ferre@microchip.com>,
 Alexandre Belloni <alexandre.belloni@bootlin.com>,
 Ryan Wanner <ryan.wanner@microchip.com>, Stephen Boyd <sboyd@kernel.org>,
 Brian Masney <bmasney+clk@redhat.com>,
 Jerome Brunet <jbrunet+clk@baylibre.com>,
 Mihai Sain <mihai.sain@microchip.com>,
 Manikandan Muralidharan <manikandan.m@microchip.com>,
 Durai Manickam KR <durai.manickamkr@microchip.com>,
 "open list:COMMON CLK FRAMEWORK" <linux-clk@vger.kernel.org>,
 "moderated list:ARM/Microchip (AT91) SoC support"
 <linux-arm-kernel@lists.infradead.org>,
 open list <linux-kernel@vger.kernel.org>
References: <20261207091603.37152-1-ada@thorsis.com>
 <20261207091603.37152-6-ada@thorsis.com>
Content-Language: en-US
From: claudiu beznea <claudiu.beznea@tuxon.dev>
In-Reply-To: <20261207091603.37152-6-ada@thorsis.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261214_122859_115876_C43AA3AE 
X-CRM114-Status: GOOD (  10.32  )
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
X-Spam-Status: No, score=-13.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS,USER_AGENT_SANE_1 autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1



On 12/7/26 11:15, Alexander Dahl wrote:
> SAM9X60 Datasheet (DS60001579G) Section "23.4 Product Dependencies"
> states:
> 
>      "The OTPC is clocked through the Power Management Controller (PMC).
>      The user must power on the main RC oscillator and enable the
>      peripheral clock of the OTPC prior to reading or writing the OTP
>      memory."
> 
> The code for enabling/disabling the main rc oscillator clock is already
> present, however, after the at91 clock device tree binding rework in
> 2018 (kernel v4.19), it was no longer possible to hook it up via DT.
> 
> Export the main RC oscillator for all SoCs featuring an OTPC controller
> where the main RC oscillator is required for proper operation.
> 
> Signed-off-by: Alexander Dahl<ada@thorsis.com>

Reviewed-by: Claudiu Beznea <claudiu.beznea@kernel.org>

