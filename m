Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 12566606A31A
	for <linux-arm-kernel@archiver.kernel.org>; Thu, 24 Dec 2026 18:32:18 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=aXk5FLAN;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ELjsCvy+
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:In-Reply-To:From:Subject:References:Cc:To:MIME-Version:Date:
	Message-ID:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=GUq0KUXW7j4f+fwjhBoHKDdUCGKnFwsfNEp39XnLRLI=; b=aXk5FLANgVSQxn
	7yIFdg4JH6Qp8lTZ76LOOchQnMIBhkhbMX9o05wlRZc+wjfkfojqzqrIFnN0NKwJHQJWlFDEw6mgY
	O6c51Wkr6Bxayq81sj3jE0Vk3Y5/EdZigbhf30aqlK/szRUbCElSNz735EnrRYg3sQDUUVE5IHxc7
	R944KcQrLi9LZc1Ri4FAW3EfxOv5st468QxqNvYdsBiWR3C6EL3ObuvMrjH+qBMCoG3CvTFNHyagI
	U+Do45VlQU+gIOu6+Mc2X4h+CWsiL+pTSbLvl9WGqhU5cYJp4wRVsNVjL+Q/Ij+qR8ykvrFooII+G
	3ZTHpdpeVNYEW/mgfiOg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgnbk-0000000Fbmo-40Qh;
	Thu, 24 Dec 2026 18:32:08 +0000
Received: from mail-oi2-x02.google.com ([2607:f8b0:4864:32::2])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgnbi-0000000Fblo-09RT
	for linux-arm-kernel@lists.infradead.org;
	Thu, 24 Dec 2026 18:32:08 +0000
Received: by mail-oi2-x02.google.com with SMTP id 5614622812f47-57e49da0b8dso289592b6e.1
        for <linux-arm-kernel@lists.infradead.org>; Thu, 24 Dec 2026 10:32:05 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798137125; x=1798741925; darn=lists.infradead.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:subject:references:cc:to:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=GUq0KUXW7j4f+fwjhBoHKDdUCGKnFwsfNEp39XnLRLI=;
        b=ELjsCvy+uqjShM3DVM87Djibm/jAWneCQEiuuddDNfAmqDnaTrHIBRMjvymZSxi74L
         aR+lSc5Kpk7npQQ2Rq81fthHMY3MTzXrK9Jfy0hwOeR6WoW37+gWbHof1uJNGI04xMp+
         7Hoh07vQ2HrBM4RoD7NVmKm1aPeL1vPOfhrBW0xjTwnx+OBWPc6wJ5nMVtH0dZpDp7H9
         qZuZy6F2ld9Eat1xwNB2jNh+Ohbq9igdHYRscKTBsFtLUc8exjZHtPxm9FBbk/YfXUmb
         csnnTH004cVBL0CTC317FlLWGhcK2c+f2M+oBFJA0Ad6cFNf66eVl3lb3Hym0+spvjj/
         hPUw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798137125; x=1798741925;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:subject:references:cc:to:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=GUq0KUXW7j4f+fwjhBoHKDdUCGKnFwsfNEp39XnLRLI=;
        b=c8w1rw00vlnhI8qbHghGRftmzy6952qSiDYYYuKIZ3XVwYB86Lq/tVQ0IGJQyFioqG
         C6/FIHP4h5ezGeGfViaVqy+6yguh69m8ZDOWiSiMXhOzmfGfmWdMYOz2RZTCaiEvmI3v
         jAicm/g3e6bG7q33OdyrsJ8L+0LHU/qdxvwt7H2o1LLFtk5LzwHJ7xhapVz3RBupHS2J
         yGwQYrGhrVgKIvvG/tQ9h8FK+Wkc/ErMNS0WLzenrWcvQTyeW/2L1wCrkGiIRyUrYOBt
         kPxYoqw0mrh2XYnMhWykxKg1jpST96/bTqKT8WwGmHA9w7ykS5bk0WqnorRDaaol9hAT
         vk7g==
X-Forwarded-Encrypted: i=1; AL+hErG5s2D2bkqorv05SdQV/Q/daemz2xWCG/FRNRdpUSirgwXp2qvqPEKpwlqkHgdfLuFvAQPHOJwBKIKBNMXQRbCV@lists.infradead.org
X-Gm-Message-State: AB4q+uGdOUT2RQ02FpT/g8LFpTKW4cFUavyiELZEaO8BWvCcZHnrtR/a
	44vGgeKOSeZAajT+xK9AF0nNJUgPSXi+92yeahOg1eqkeLP5L01ZKmDn
X-Gm-Gg: AZFdTZfPp7Cw9RLcp51J9bfXFifzHdu2YZJokjIRToeI6Nwa7l5BapO9w90BIXW8Tf0
	7R7xFAgHew/T1KKD+FPZzgUBECEh0KRfdPheXmFWTQyjlu8cvy4LFRZdLJvb3ioYtD8ZhypBghJ
	sun9NpGWdggcvVLSOpyf18S06yPU/lUkcvNxN9d8VHBr4EaPv5aE3cnsnSV2fKJ+yfE7CEzdWT/
	9t/OVWBE6f3puicSZ4xpqkCAFfxR84IRwZG2LyuBgW/+bqIriGOJg7WGyXPfT0bRvOii1EsPFrA
	rIdg+Ttj0V5csWWMnfcbs7IRbRrL05yNjL9mmCH0ndKuiMtmH2q1sfmwKXB0JVNoNYnSTjj0eZQ
	DJuo2iWq4oJADU71o6wlBRea/LANA9dej8rANqkI+OTNOdZHduW1mJgBBkbgLfrkepXeVTNznuD
	Jd3iWfpAAKoUN3PrlfB1Qk1mHr+FfMyGYySM0rGo7WX/uimGMUiwdWXJyKJwZRG7d7+2/d/PYTb
	yMvO2aSJ8mHk+Ad6T/ykcDG8yyjxbNMPw8mY3zo4xz7FBqs1F0q4UvU3/AHwEZbhAL5L44AmRwq
	j7AhAJqKzxedTL2PrJTARn29BFwMiixNn0sWb8xTvDwn6EaqTjAaeWUg2w==
X-Received: by 2002:a05:6808:1903:b0:586:73a8:c8bc with SMTP id 5614622812f47-589a334e2bfmr6377601b6e.25.1798137124747;
        Thu, 24 Dec 2026 10:32:04 -0800 (PST)
Received: from [192.168.0.98] ([50.26.120.197])
        by smtp.gmail.com with ESMTPSA id 5614622812f47-585664cfec9sm12696755b6e.9.2026.12.24.10.32.01
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Thu, 24 Dec 2026 10:32:03 -0800 (PST)
Message-ID: <ad7b5701-4d8f-4554-9ddc-b97991da4fbc@gmail.com>
Date: Thu, 24 Dec 2026 12:32:00 -0600
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
To: lorenzo@kernel.org
Cc: angelogioacchino.delregno@collabora.com, deren.wu@mediatek.com,
 linux-arm-kernel@lists.infradead.org, linux-kernel@vger.kernel.org,
 linux-mediatek@lists.infradead.org, linux-wireless@vger.kernel.org,
 matthias.bgg@gmail.com, nbd@nbd.name, ryanbrue.dev@gmail.com,
 ryder.lee@mediatek.com, sean.wang@mediatek.com, shayne.chen@mediatek.com,
 wang.zhao@mediatek.com
References: <ayZxR_p67epCvZUO@lore-desk>
Subject: Re: [PATCH 2/4] wifi: mt76: mt7663s: park the TX worker across
 suspend
Content-Language: en-US
From: Ryan Brue <ryanbrue.dev@gmail.com>
In-Reply-To: <ayZxR_p67epCvZUO@lore-desk>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261224_103206_081359_825BDD75 
X-CRM114-Status: UNSURE (   8.29  )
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
X-Spam-Status: No, score=-9.6 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_SANE_1
	autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Lorenzo,

> >  static int mt7663s_resume(struct device *dev) > @@ -239,6 +245,7 @@ static int mt7663s_resume(struct device *dev) > 
> mt76_worker_enable(&mdev->mt76.sdio.net_worker); > > err = 
> mt7615_mcu_set_drv_ctrl(mdev); > + 
> mt76_worker_enable(&mdev->mt76.tx_worker);
> why not before mt7615_mcu_set_drv_ctrl()?
>
> Regards,
> Lorenzo

No good reason. If it runs before the driver has the chip back, it only
queues the wake work, which waits on pm.mutex and does nothing more. I
will move it up to the other workers in v2.

Thanks,
Ryan Brue

