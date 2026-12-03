Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 27904606A322
	for <linux-arm-kernel@archiver.kernel.org>; Thu,  3 Dec 2026 10:28:33 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=1zOtTaHj;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=EuHP7iL/
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:MIME-Version:
	Content-Transfer-Encoding:Content-Type:References:In-Reply-To:Date:Cc:To:From
	:Subject:Message-ID:Reply-To:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=baPHAUVn105IsuTimJ1w9BpmOZR7M38wctrS7SDWUmY=; b=1zOtTaHj6rLxvV4674HShvGwzY
	ZEQoxpDNu1R+/rq7DE1I5HYuhadhnW0JUU7r+Iw70VANf/Mtpupy8KZDUn8E41/yX+xE0vffseJS/
	ugcHKEZu5guvfMqVQwojuD9ufWc4931ykQ7aGyxm3U02yY93KSnrD9cMBSO967Xoc7P77CwPObJFg
	nPdhdWcEgSlAVtEAPXAwj0rrqRBTnwg0FBDCmr4UiDvhWTUHDIFV6DTSd2hxxuGqcA9owfiTGY+EF
	o9ft4WhkCC8JbF9FtjwWpoizkM+nhpMraB09Iw4gTAxp5GUwO43Z8Iads0ZYNLpfNsKKsHH76f+jq
	V52QsOUQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZ438-0000000E9vw-1jD9;
	Thu, 03 Dec 2026 10:28:26 +0000
Received: from mail-wr1-x432.google.com ([2a00:1450:4864:20::432])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZ434-0000000E9uh-1Kzx
	for linux-arm-kernel@lists.infradead.org;
	Thu, 03 Dec 2026 10:28:24 +0000
Received: by mail-wr1-x432.google.com with SMTP id ffacd0b85a97d-4b52fcb410dso478439f8f.1
        for <linux-arm-kernel@lists.infradead.org>; Thu, 03 Dec 2026 02:28:21 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1796293700; x=1796898500; darn=lists.infradead.org;
        h=mime-version:user-agent:content-transfer-encoding:content-type
         :references:in-reply-to:date:cc:to:from:subject:message-id:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=baPHAUVn105IsuTimJ1w9BpmOZR7M38wctrS7SDWUmY=;
        b=EuHP7iL/3oSfvcFiU+tHM+rHCLueR5bH7QJyZMdMZvk83a0dmSSyPTUPauGeDFXY73
         zUOxYADZj3D+Bd8yas1leOJsUg/x3nAOxT1UoFRHFlHOUUq+8I037fib3LzcWqGmjr7C
         Jg+CV/rW7ZaeIN5nBImlCrvsW0M0p3TIyJwbgyTQNkYe4xK8JLi9EyqKaL9XZKY3L8D4
         LX/tdSZCYuvM5JO8E0BJCe01cH2CE3/1DzZEIVam+iGA/Rd5YdZ9gvKFJ/xGPtJkK6T2
         g+q4YYI+ZnRCkVqJRTqujhWMedDeiYzPwP0BZ7tgFkhgWQMM4HrgsKnsPA1XxHfOnR3+
         kNWg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796293700; x=1796898500;
        h=mime-version:user-agent:content-transfer-encoding:content-type
         :references:in-reply-to:date:cc:to:from:subject:message-id:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=baPHAUVn105IsuTimJ1w9BpmOZR7M38wctrS7SDWUmY=;
        b=Cicp3M/iuG/MpHLVlGGtzuSk8Y59S//aMMNKVbeMMe1ZpttVCU+sacDmwmT1Tfcy5/
         axJRonL5XND4px2nJLfmbRunx5qBlEc9Fvqi1k4AWAw3SYB6c0RCewVJSij6uW29zHLO
         HcPVO5tPE+ycwT0ep89Hipuf7shM2uK8kxpsi5sD2HfUB4yDom9mQP5/l7r2JLPbkj53
         3Jl4SY6e728I+zF8JC3AoI7Yr3FbS41bKtX/xK6bMIridxbBE4Lh+EIyVImSqeyuAS4Q
         S7xC9OE8vUtunCiyBjho5CIn+NDyEdCabeXyqbGEjd/II6a3Lpll1QrTIvFSpu9h+T21
         5j6Q==
X-Forwarded-Encrypted: i=1; AL+hErE+2zPqK+35UJUjbZQuEO8eVltzsfTJgsJTAc37J1b3IS66bO5XzfJdynB5CGsrdhdRGcAsPs0Q91PRk2cAexAV@lists.infradead.org
X-Gm-Message-State: APuU4Z/pVUAKDtvSaZvAsqWW5mSWd7TzxN42Yy4vnYlaJ6AOVHnUGPzb
	P0VPA7X987JDA1O84TSay5B4HX2dRG1adIdKQlRGRMjpM/l+QwgXIAsa/mj+Fop7y1c=
X-Gm-Gg: AZFdTZcBgMBZTGBJu/OcTOj7uZmTn/SUxQ80IF5vOE4fsnC//BD6P4DghBw8Yh5XAOn
	n9Wqp+GusLbCvJnxNgc6+4ZX+/+qHOhEHeuIZH7Z2UczMGzU7sX8sDN2PMjFALfjzBG9f7Ef/bP
	x0butYPb5JWb4XdSfNl+dxf1m23IS9JYV3LR1TNrszxK2CtF15Dbgk6aQrVGgp/xQ2r36ZCwwUO
	LclBlXl7L8HlD9+FzeQYabafDIbJOa6mgteQuztF/m8cV+Z2pHurBfPQU2p7kCBD7EeGD9cpjUa
	eXd3zPaerQR07Cclp+Ac0CmYZ1Z8jnot/gjQUl7Gy1dLbysF38Z/C+k4Dr8okXn96G0kuz10LhK
	56JIUtoX2PNTg/hcsA8m7R1LadtBc/mvDv9E5AeBq/ErMmb/u87n/13c7Rqpec9m9+aU4RLFQjW
	A7DXP7jN3iTXXnTH//3Y+/jVfnWNdTNpRbRGVT+BuPIgA+ivHpky+Xgdz5TUz4CkTR+mzUt4eYa
	Pi5SasGuyghni6uuQR9xQi23itEac3FasB3TYn5+NTE13QCBtEYjlhe1naReiCvMm8b+nETbCVA
	82fwLzCk4aTKgpWRhESMVwHDZP0W4Jxgwg==
X-Received: by 2002:a5d:64c9:0:b0:4cf:f441:d72d with SMTP id ffacd0b85a97d-4cff441d8d3mr2272349f8f.9.1796293699937;
        Thu, 03 Dec 2026 02:28:19 -0800 (PST)
Received: from draszik.lan ([109.255.181.4])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4cea296f852sm5237882f8f.59.2026.12.03.02.28.18
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 03 Dec 2026 02:28:19 -0800 (PST)
Message-ID: <9b9d07921a05c8520fc53552f7c59ed6f7d8c2ac.camel@linaro.org>
Subject: Re: [PATCH v2 2/7] Input: s6sy761 - split into core and I2C modules
From: =?ISO-8859-1?Q?Andr=E9?= Draszik <andre.draszik@linaro.org>
To: Lukas Timmermann <lukas@timmermann.space>, Lukas Timmermann
	 <foss@timmermann.space>
Cc: Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>,
  Conor Dooley <conor+dt@kernel.org>, Andi Shyti <andi.shyti@kernel.org>,
 Peter Griffin	 <peter.griffin@linaro.org>, Tudor Ambarus
 <tudor.ambarus@linaro.org>, Alim Akhtar <alim.akhtar@samsung.com>,
 linux-input@vger.kernel.org, devicetree@vger.kernel.org, 
	linux-kernel@vger.kernel.org, linux-arm-kernel@lists.infradead.org, 
	linux-samsung-soc@vger.kernel.org, Dmitry Torokhov
 <dmitry.torokhov@gmail.com>
Date: Thu, 03 Dec 2026 10:28:38 +0000
In-Reply-To: <65f2dbe8-b582-4e84-bced-7fe02bb56938@timmermann.space>
References: <20261128-lat3st-google-raven-touch-upstream-v2-0-1be5c1029087@timmermann.space>
	 <20261128-lat3st-google-raven-touch-upstream-v2-2-1be5c1029087@timmermann.space>
	 <awz3XATT4k0l4T0Z@google.com>
	 <ff91db46fb6a98d3f600f1e7553d544416318554.camel@linaro.org>
	 <65f2dbe8-b582-4e84-bced-7fe02bb56938@timmermann.space>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
User-Agent: Evolution 3.56.2-9+build1 
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261203_022822_398009_56196C54 
X-CRM114-Status: GOOD (  15.32  )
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

Hi Lukas,

On Wed, 2026-12-02 at 19:15 +0100, Lukas Timmermann wrote:
> At first, I tried to do this patch with regmap as I thought it would be=
=20
> cleaner. But the touchscreen isn't really register based but works on=20
> single commands. As far as I understood it, regmap has features like=20
> caching, bitwise operations and handles IRQs in conjunction with=20
> registers.

REGCACHE_NONE is the default, and custom framed SPI protocols already use
devm_regmap_init() with custom  .read/.write callbacks, e.g.
drivers/input/touchscreen/goodix_berlin_spi.c paired with
devm_regmap_init_i2c() in drivers/input/touchscreen/goodix_berlin_i2c.c

> So on second thought I kept the transport code and just did=20
> the split.
>=20
> But I have to say I'm still learning when it comes to kernel=20
> development, so any advice is always welcome. :-)

Regmap is great, as you get tracing and locking and debugfs for free
and it's a nice abstraction and you should be able to get rid of the
manual I2C transfer code in this driver.

It looks doable - you could do something like regmap + a separate
cmd(dev, u8) callback (like drivers/input/touchscreen/tsc200[45].c) to
allow for the 0-byte payloads (SENSE_ON|OFF) and custom SPI .read/.write
for the framing (like drivers/input/touchscreen/goodix_berlin_spi.c)

That would reuse devm_regmap_init_i2c() and regmap locking/tracing for all
data transfers (except the 0-byte payload).



Cheers,
Andre'

