Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 25BB9606A31A
	for <linux-arm-kernel@archiver.kernel.org>; Thu, 10 Dec 2026 05:48:16 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=z4grsz31;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=T51zRVnt
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:In-Reply-To:From:References:Cc:To:Subject:MIME-Version:Date:
	Message-ID:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=hzZad+YlPeTs59q0+5aRtHF4vRur3R6l1mNv7ulx5Wc=; b=z4grsz31BeAI5x
	A/XxH8Ks0Nw/kjfDBBOG148ILbJQR0KDWGAG3ySeZ2mOGwcfL/d8QBV7BcdSv9V2JY9O4z1M/XjrH
	4I9M4rv7VTVGgMAlqiNLB0LeEZ33/sbRj7lB8UmsHH6CenXJvh56kjxhMyExKXWB3RGukEt25czY6
	LadwaY50wwgzS0dLlA83PmPGq0qSnv81/yJmoBy7J8wdm5yvDUTwXHes49jJ3PGPMsV5TwHbt7Crz
	iGZbCoixQIujeMZKfHw88i1s6spT7V/2LwDiWhCXlC1PUnqTOKKLMwSdiouGSo4X7Ry+964WY5R4k
	wAbFmbE+aQhP2duBRdUw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbX0j-0000000Duvk-3pHT;
	Thu, 10 Dec 2026 05:48:09 +0000
Received: from mail-pl1-x633.google.com ([2607:f8b0:4864:20::633])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbX0g-0000000DuvL-32MG
	for linux-arm-kernel@lists.infradead.org;
	Thu, 10 Dec 2026 05:48:08 +0000
Received: by mail-pl1-x633.google.com with SMTP id d9443c01a7336-2f02ee04378so2259815ad.1
        for <linux-arm-kernel@lists.infradead.org>; Wed, 09 Dec 2026 21:48:05 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796881685; x=1797486485; darn=lists.infradead.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=hzZad+YlPeTs59q0+5aRtHF4vRur3R6l1mNv7ulx5Wc=;
        b=T51zRVntmEfj9avBRwVpQAVN1oaeM86IXFaZv82BzkYzINYDwuYjxhdQxe2GRvrLBG
         CXwWgsIPsLI84xaStNjY6UPBUV1Yl/xlzvJ2RDUBhOdlIVwTdyx03Izw61zVbShw2zPc
         IUDBbwXxTxoG26aOhqedsZiGl3oHw6g0H7meaM/jbRzeq9cTnlasJJHGiXa0RIYDgK/t
         yPDP/9ZCrbjvkNt11SwUH0xRXIwyP3Rw1GE97O5BwBJUl3deQzu7FsS2vux1egnPExeD
         DdwGwnsKTwCh43kahQnw0f/VgCD7uuuUxH97eTggQcFbNaPI2KBFxFFwRwe0LwyErhpj
         dXgA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796881685; x=1797486485;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=hzZad+YlPeTs59q0+5aRtHF4vRur3R6l1mNv7ulx5Wc=;
        b=18uzipQHC5J7EaBTWtgkphgibDfqCxIhZKWbg4qRkDDIV8FdOznkSNqo8YbDATAfwx
         UTQiStSgYVbPUrT/i8qn4F2YP+VSGS1OZJi4vySCiZkueSF4LbzDyrc1uZypgihdtynz
         u2mhpcziJwLLOnn6sLWZ/Maj0jd/Ud20OEjQQJeyqrrd1V1VetrhoLYvfcFBTovApQTc
         Sppr3fXrwqWORPz6+ODN8Z+MzEiOvVIz+5lfg+XV09MAZg5NHjH96zj6DIA6sIx2yJsv
         PiY8zuK6v5DBbAMoQczZI6govPVZRsR7RBCvd4dyttPcYaNOq5IDgRjztMgoyFhd0snL
         HzPQ==
X-Forwarded-Encrypted: i=1; AL+hErHZapCNM8nlhpsazqvSikyi1RtaJxOzScVLA7dOturhWWDf8s3XgfJxwfpP/Wkra4gz2pz2chRDqEfpAYghOjQa@lists.infradead.org
X-Gm-Message-State: AB4q+uEDPe1tv/pUTD5bnvJ6ey4LImtCqqRP1h8Vt7s8JLalZx5JkB0B
	LkhX58+gL1Jnu9uUf0nd6RreSqjPo+QIJZrVIMaX/utYm6wVPAZhP66wVl7Dlg==
X-Gm-Gg: AZFdTZeacu4KxeDUaJZ3IXeEGI6KfUTxtis5X8aedbo6EYjsf6AvGSdYOQuwpvByG2U
	i1CBwD2ZSFFPXx5KaZZwMFVgoZVkzzsnzlU1//C4WTGITsEaZNsjXLnwhOjMB1xjQsZneKBvn+d
	aliKQiw0Hx0nqEhWxKX6qwI0qFPYwWTa3dupoTZoXoxnwKmq2DwjDHyjUOZVvfpQ37Xn1f1+YTT
	ngmfI/9DvjALTl+CLUdylqyyyRN7EdB+E9j3xzZWd2f22A1CMi3P8s1jPK3wMVTjoMzByWlYJz/
	5P/sbEV50x8aVUr2Tayf5eKdpm2Dcvel6ym/VHV88c1ikXzuX1zOcrcDak16EYleWolxGp+1i4x
	C1JHVqt8j9c/lNnbw1pbtFmjmj4ZBQlYSg7QvZub9Io5BBfbj974ZwnfZhaO914TUQEyWLgXPvv
	D9AjjaGTiHo3vwh07v19610K/gajzCxDKbD2S5cCECiqYPvD8mdYyi/P9MATJgbl+ITZV0IYvfi
	LlAozpGmEnfmYiglGYjpVGhzHEWAUxyJryu/6kXL/+VIjqOzXmYHUsYSLS5Re4zHRR7sWx3VHi7
	4SdRlUmw2A3cAXoLJmb+YZDfqQ2J3dhrNZrrAgRxi5hO/MvCUo/kErUz7hUxTH5hcSFgXvuXn4E
	tZcKPlSTzv2s=
X-Received: by 2002:a17:903:468d:b0:2ed:130f:869d with SMTP id d9443c01a7336-2f42c438bffmr52645095ad.43.1796881684734;
        Wed, 09 Dec 2026 21:48:04 -0800 (PST)
Received: from [172.19.1.47] (60-250-196-139.hinet-ip.hinet.net. [60.250.196.139])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f42c412495sm31014625ad.74.2026.12.09.21.47.58
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Wed, 09 Dec 2026 21:48:03 -0800 (PST)
Message-ID: <ae2ac3ff-d009-4855-bfad-182d279f3cb6@gmail.com>
Date: Thu, 10 Dec 2026 13:47:56 +0800
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v3 0/5] arm64: dts: nuvoton: Improve MA35D1 support
To: Andrew Jeffery <andrew@codeconstruct.com.au>,
 Miquel Raynal <miquel.raynal@bootlin.com>, Jacky Huang
 <ychuang3@nuvoton.com>, Shan-Chun Hung <schung@nuvoton.com>,
 Avi Fishman <avifishman70@gmail.com>, Tomer Maimon <tmaimon77@gmail.com>,
 Tali Perry <tali.perry1@gmail.com>, Patrick Venture <venture@google.com>,
 Nancy Yuen <yuenn@google.com>, Benjamin Fair <benjaminfair@google.com>,
 Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>,
 Conor Dooley <conor+dt@kernel.org>, Arnd Bergmann <arnd@arndb.de>
Cc: Thomas Petazzoni <thomas.petazzoni@bootlin.com>,
 Steam Lin <STLin2@winbond.com>, linux-arm-kernel@lists.infradead.org,
 openbmc@lists.ozlabs.org, devicetree@vger.kernel.org,
 linux-kernel@vger.kernel.org, Krzysztof Kozlowski <krzk@kernel.org>,
 Conor Dooley <conor.dooley@microchip.com>, stable@vger.kernel.org
References: <20261209-perso-ma35d1-upstream-dts-v3-0-ea3af72cf809@bootlin.com>
 <8a7594228415300dae98b6cbedd7f748a5c10d8c.camel@codeconstruct.com.au>
Content-Language: en-US
From: Jacky Huang <ychuang570808@gmail.com>
In-Reply-To: <8a7594228415300dae98b6cbedd7f748a5c10d8c.camel@codeconstruct.com.au>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261209_214806_792770_6F778E6E 
X-CRM114-Status: GOOD (  21.31  )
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
X-Spam-Status: No, score=-9.6 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_SANE_1
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1



Andrew Jeffery 於 2026/12/10 上午 07:02 寫道:
> CAUTION - External Email: Do not click links or open attachments unless you acknowledge the sender and content.
>
>
> On Wed, 2026-12-09 at 14:55 +0100, Miquel Raynal wrote:
>> I am in possession of an MA35D1 NuMaker board. The SPI controller has
>> been contributed, but:
>> 1- it lacks a DT description
>> 2- it does not work with current clock driver
>>     [fixed]
>> 3- it can be improved
>>     [done]
>>
>> This series is addressing #1.
>>
>> Signed-off-by: Miquel Raynal <miquel.raynal@bootlin.com>
>> ---
>> Changes in v3:
>> - No change, just resending the DT bits alone since the clock bits have
>>    been applied.
>> - Link to v2: https://apc01.safelinks.protection.outlook.com/?url=https%3A%2F%2Flore.kernel.org%2Fr%2F20260904-perso-ma35d1-upstream-dts-v2-0-30ce255a401f%40bootlin.com&data=05%7C02%7Cychuang3%40nuvoton.com%7Cb2077904b8e24e0efb5c08df564890ef%7Ca3f24931d4034b4a94f17d83ac638e07%7C0%7C0%7C639324541835527288%7CUnknown%7CTWFpbGZsb3d8eyJFbXB0eU1hcGkiOnRydWUsIlYiOiIwLjAuMDAwMCIsIlAiOiJXaW4zMiIsIkFOIjoiTWFpbCIsIldUIjoyfQ%3D%3D%7C0%7C%7C%7C&sdata=1fGPcjQdIdzUiFA8aY%2BFLuwjAW6MLpyVrw6SQ%2BsS%2B8I%3D&reserved=0
>>
>> Changes in v2:
>> - Edit the binding file to mention the new compatible.
>> - Add a model and a compatible for that board.
>> - Link to v1: https://apc01.safelinks.protection.outlook.com/?url=https%3A%2F%2Flore.kernel.org%2Fr%2F20260813-perso-ma35d1-upstream-dts-v1-0-bb237fd7c3c2%40bootlin.com&data=05%7C02%7Cychuang3%40nuvoton.com%7Cb2077904b8e24e0efb5c08df564890ef%7Ca3f24931d4034b4a94f17d83ac638e07%7C0%7C0%7C639324541835542979%7CUnknown%7CTWFpbGZsb3d8eyJFbXB0eU1hcGkiOnRydWUsIlYiOiIwLjAuMDAwMCIsIlAiOiJXaW4zMiIsIkFOIjoiTWFpbCIsIldUIjoyfQ%3D%3D%7C0%7C%7C%7C&sdata=%2FIhVZ7TNgfLUueLPN3mBU93g2SC3FyXatmiBLnepG90%3D&reserved=0
>>
>> ---
>> Miquel Raynal (5):
>>        dt-bindings: nuvoton: Add NuMaker compatible
>>        arm64: dts: nuvoton: Add QSPI0 node
>>        arm64: dts: nuvoton: Add NuMaker board
>>        arm64: dts: nuvoton: ma35d1: Drop HXT clock output name
>>        arm64: dts: nuvoton: ma35d1: Add LXT crystal and clock-names
> I've applied patches 1-3 to bmc/linux nuvoton/arm64/dt as Jacky had
> already provided tags for them. I've conservatively not applied 4 and 5
> for the moment, pending Jacky's review, though I have no concern with
> them myself.
>
> Thanks,
>
> Andrew

Hi Andrew and Miquel,

Andrew, thanks for picking up patches 1–3. Miquel, thanks for adding 
NuMaker support
and for working through the MA35D1 clock fixes.I appreciate the work 
you've put into
improving the platform.

I agree there's no need to respin just for the Fixes tag in patch 5.

I noticed one issue with the ordering of patches 4 and 5. With the 
updated clock driver
in clk-nuvoton (4154c8b3d3bc), hxt_gate falls back to the registered 
clock name
"clk_hxt" when the DT has no named "hxt" input. Patch 4 removes that 
output name
before patch 5 adds clock-names, so hxt_gate can be left without a 
parent at the
intermediate commit.

I'd suggest dropping patch 4 and applying patch 5 while keeping 
clock-output-names = "clk_hxt".
The controller can still find the crystal through its named "hxt" input; 
the output name doesn't
need to change.

Miquel, if you're fine with that, and Andrew, if you're happy to make 
the small adjustment
when applying patch 5, I'm happy for it to go in that way without a respin.

Thanks again,

Best regards,
Jacky Huang





