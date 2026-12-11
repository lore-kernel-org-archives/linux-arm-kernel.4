Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9F565606A325
	for <linux-arm-kernel@archiver.kernel.org>; Fri, 11 Dec 2026 05:20:05 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=inV5KZAR;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=cSeUG6YN
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:In-Reply-To:References:Cc:To:Subject:MIME-Version:Date:
	Message-ID:From:Reply-To:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=gteVE9pjkCLQolnHhR+f8eMN+kfnleioiWBF0UIgpvE=; b=inV5KZAR54SC0gRNmFJvGICJZ7
	lnNqsD+kIti5MmdF+CfX2RRbsVj54gSO3CA/XjNF3/L3cuNEjWgRLmx0A9+YO8QOvTjcd4p/aFElH
	l9DnoWOghSwHD+Gro+Pz9tD2pkzCi+S/04uSjhnCaiXeOU8snq8Y2pR29gDrpsafs0uUZ6hQx0d0M
	dfTNicF26dKfzt4ATPz+1RsQ0lhK3nxwsJfVCK/8bpJZAKtdNE4ZR5bs3HSUHXeEHF6JogG/v/Mi3
	Y8AKTUsR22XUMlZF6P72VJK4/t5EHm/ZOuFtxieYyMCewP2eeBu0B9K8a3Fie8HFcopoNTgQhBqBF
	gSPNc2kg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbt30-0000000HJod-1xlt;
	Fri, 11 Dec 2026 05:19:58 +0000
Received: from mail-pj1-x102c.google.com ([2607:f8b0:4864:20::102c])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbt2y-0000000HJoI-1T4O
	for linux-arm-kernel@lists.infradead.org;
	Fri, 11 Dec 2026 05:19:57 +0000
Received: by mail-pj1-x102c.google.com with SMTP id 98e67ed59e1d1-3b602512f9aso287124a91.1
        for <linux-arm-kernel@lists.infradead.org>; Thu, 10 Dec 2026 21:19:56 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796966395; x=1797571195; darn=lists.infradead.org;
        h=content-transfer-encoding:content-type:in-reply-to:content-language
         :references:cc:to:subject:user-agent:mime-version:date:message-id
         :from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=gteVE9pjkCLQolnHhR+f8eMN+kfnleioiWBF0UIgpvE=;
        b=cSeUG6YNVmWJmoOWRd6scclbnu6hh1H+14SJM224OlXPVrbb4qK0kfSoZkwncqFKTU
         hfUSm0a5RVl9iQQaoePaU9PBJagcSvQbpBciqYEdWr/uoDfAyoSLN4eBnJxwW2VCR5Sr
         AGLMTkahjh9JlZnJhJojDjtx8a2a5Lp22ToaUsXedl2KuYN7X/6Pme+AUepKSRwc9IIz
         tpgD8fPTGpspNh1oHwAyN3J1dkltOot3ArUHvbr9xj1HP0hlsE4A47tI2YaTSwci+2LU
         HXOzeYAiNjiTqcf/lBlOFeu1OjuR5AtEajZQuXL8l1jQYeN7oRcgaH1iyAVcYkq21gQ6
         Ws8Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796966395; x=1797571195;
        h=content-transfer-encoding:content-type:in-reply-to:content-language
         :references:cc:to:subject:user-agent:mime-version:date:message-id
         :from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=gteVE9pjkCLQolnHhR+f8eMN+kfnleioiWBF0UIgpvE=;
        b=RKmDlfzxvyosHx3hHJn84hBcfC4wHugEHKHYd4vO5c7QwGUMjcjlACYiJsq2poHRZT
         l8waymt+73gSskQ4jzDEACUYtJuKohxzLIz3NOcjKXC8mfnAFHYyqI9UEWjeDQNvlBgG
         W7UtYaOHxgODKQQQKA9SehD1lav5jTstQG4qxZm1g0fCadmaYfyau27f4kbtzz/BLgT6
         sv/eqV6l0TInNMx6iEfaJDeKG6Kpbh1aH1OoSezMMBrzGHJOFAudLlr+iTOq6awzywua
         UT1O9eOYw3i2i5u+cE4Ff/YvcIpiq1XYmc1/qqBm++mKMnsafkYDhP+VWZGPeGd/Fch7
         eGNA==
X-Forwarded-Encrypted: i=1; AL+hErGVx7c541tIQUpVWm6BhmiABpSFwMFK0lnDBK2Hf25K49WVy0xM01vk0jeL9nI09AEvHpOIMfL9IkhY4jxE15XW@lists.infradead.org
X-Gm-Message-State: AB4q+uFTI1wApAlT6tqGpWtd0uILvVLWAiD9O5fIREr7xAq5qv5jz3n6
	52OfcV+aV24BTGdT8XSs6b+QY6+CcajZkiYUFRtYkT8UaM5VSq5cxYy8
X-Gm-Gg: AZFdTZc83DdSet2flIEJ4KFntu0jEFYCaONEnnSfj8a6yKdJ8OmqBLBQeH4C5noE2k1
	Go2Vd+A73PLmLao6eHfO9QV0iL1ghy5gm6hc4P5xq+/wkIhJQLzkLgF3MbY2YI0BML+YzbGEy0p
	sWr79rM5sWRFtrmUf+zF5EFZZcq7dOnEeGvo/X9a8kfZdUFYI2Cw5XE2ccy7l+bLEhgiw+wGRnU
	NSgXE4hCVraT5vw2iFBe2CHJ1S1fKFFcRaCwkfqs00vycZ7WgIcGn+m31gqvQ1zN+AiTv5j8lnu
	vGs0kJkxbCK+NLmocNzWF2W133I8OGwUs3jtcR/FKtD5pFwjOEL8tKeD0LjnAAYZ6dMUO6/lknc
	f6//veUexse33ZCJZtF+6zDszNlB/EJpUmN2zig2PrA/FbPuxH3hrSq1wIADlPmi4Ht692aoDWm
	2lHcH6QgShHsl8ni9+CRHr12ZF0wlZfz0BDZb0iYij/ag6Rw/zDFsIBYCTsHpM+w/qrD/9PAwm9
	5W8mjUKS5MKXr7AoTHcnjXSjNvRM7PiMvcVjG3gy+whJEPihjvPna/duCEyhVh5aM6NKbrBWyZf
	RwmrNoKkiixe3GYTzqNHMXR5tiklVP5k+MGAYRKSJXZQD7UDysJ+88aycYNSDds2BSTLN6L9BQG
	kbVeLig==
X-Received: by 2002:a17:90b:5690:b0:3b8:adae:ba7e with SMTP id 98e67ed59e1d1-3b8ba6d6849mr1339653a91.13.1796966395166;
        Thu, 10 Dec 2026 21:19:55 -0800 (PST)
Received: from [172.19.1.47] (60-250-196-139.hinet-ip.hinet.net. [60.250.196.139])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8e7f19a2308sm760520b3a.17.2026.12.10.21.19.52
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Thu, 10 Dec 2026 21:19:54 -0800 (PST)
From: Jacky Huang <ychuang570808@gmail.com>
X-Google-Original-From: Jacky Huang <ychuang3@nuvoton.com>
Message-ID: <e04176cd-7539-4cf6-b4a3-081c37304c80@nuvoton.com>
Date: Fri, 11 Dec 2026 13:19:51 +0800
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH 2/3] spi: ma35d1-qspi: reschedule during long PIO
 transfers
To: Mark Brown <broonie@kernel.org>, Miquel Raynal <miquel.raynal@bootlin.com>
Cc: Shan-Chun Hung <schung@nuvoton.com>,
 Thomas Petazzoni <thomas.petazzoni@bootlin.com>,
 Steam Lin <stlin2@winbond.com>, linux-spi@vger.kernel.org,
 linux-arm-kernel@lists.infradead.org, linux-kernel@vger.kernel.org
References: <20261118-winbond-upstreaming-ma35d1-qspi-cont-read-fix-v1-0-e5066ad2efe3@bootlin.com>
 <20261118-winbond-upstreaming-ma35d1-qspi-cont-read-fix-v1-2-e5066ad2efe3@bootlin.com>
 <179692142444.176092.15328537165369399840.b4-review@b4>
Content-Language: en-US
In-Reply-To: <179692142444.176092.15328537165369399840.b4-review@b4>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261210_211956_400291_E472E5A8 
X-CRM114-Status: GOOD (  17.03  )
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
X-Spam-Status: No, score=-14.6 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,
	USER_AGENT_SANE_1 autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1



>> The driver performs every transfer byte by byte in PIO mode, polling the
>> FIFO status between each byte. Since spi-mem operations can span over an
>> entire block (128 or 256 kiB), the CPU may be kept in this loop for a
>> long time.
>>
>> The spi-mem ->exec_op() path does not go through __spi_pump_messages(),
>> which is where the SPI core adds a cond_resched() after a transfer. On
>> kernels without involuntary preemption (unlikely on embedded systems
>> with this controller, but still), nothing would yield in between. To
>> avoid keeping the CPU for ourselves for too long in these cases, add a
>> cond_resched() point every 4 KiB in the data loop.
>>
>> Signed-off-by: Miquel Raynal <miquel.raynal@bootlin.com>
>> ---
>>   drivers/spi/spi-ma35d1-qspi.c | 3 +++
>>   1 file changed, 3 insertions(+)
>>
>> diff --git a/drivers/spi/spi-ma35d1-qspi.c b/drivers/spi/spi-ma35d1-qspi.c
>> index 1ec631afa403..65dbad6f63c7 100644
>> --- a/drivers/spi/spi-ma35d1-qspi.c
>> +++ b/drivers/spi/spi-ma35d1-qspi.c
>> @@ -328,6 +328,9 @@ static int nuvoton_qspi_txrx(struct nuvoton_qspi *qspi, const void *txbuf,
>>                val = nuvoton_qspi_read(qspi, NUVOTON_QSPI_RX_OFFSET);
>>                if (rxbuf)
>>                        nuvoton_qspi_rx_byte(rxbuf, i, val);
>> +
>> +             if (i && !(i % NUVOTON_QSPI_MAX_TRANSFER_SIZE))
>> +                     cond_resched();
> This won't trigger for NUVOTON_QSPI_MAX_TRANSFER_SIZE or smaller
> transfers but the driver asks the core to split the message into chunks
> of that size so it should never trigger.
>
> --
> Mark Brown <broonie@kernel.org>

Thanks for taking a look. I agree that the condition won't be reached on the
regular SPI message path, where the core splits transfers into chunks of
at most 4 KiB.

For supported SPI-mem operations with native CS, spi_mem_exec_op()
calls the controller's ->exec_op() directly, bypassing that splitting.
With patch 1/3 applied, the driver passes the entire data phase to 
nuvoton_qspi_txrx(),
so a data phase larger than 4 KiB can reach i == 4096 and call 
cond_resched().

Since that's the path this patch is meant to cover, I think the code can 
stay as is.


Best regards,
Jacky Huang

