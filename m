Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 26315606A31A
	for <linux-arm-kernel@archiver.kernel.org>; Fri, 11 Dec 2026 05:25:36 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=Ez62hLGL;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=wd3KWvMh
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:In-Reply-To:From:References:Cc:To:Subject:MIME-Version:Date:
	Message-ID:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=On6dzb4fpRwQkT7pGNF4hyohK66ZpzJlJbEsHiUFMPc=; b=Ez62hLGLotH5pO
	qLj7oeXp/If6/Q/8PfRS6l74BP3eZ4zZ6qPDPyC+xddIM+mke9ZVzn/6g9o4WI3LsjK3RlkepcDn0
	A63S3Hl1qatj4YTmlfuA7MwGWa45/p0+tgvf16IbMM4MPYewexe03G4GiXaW/Oj+gRb4ASbdXSoel
	BA+A44EawpNbqlxDOQp9dWXV4rSeXW0vtA2BsY3kHLpJz3PaE2Fyx28vAKTYOMJHfuCOF2RtSovNI
	/aWHtWKXYc9CVD5TflyfqxQfT1+XK9++SZgHEzcIh2nffPeoNITU3O80kW331+/WLPgteNzES5oFv
	wRTL/nrtkppQojpHDEGA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbt8K-0000000HKDA-2nOr;
	Fri, 11 Dec 2026 05:25:28 +0000
Received: from mail-pj1-x102e.google.com ([2607:f8b0:4864:20::102e])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbt8I-0000000HKCY-2Zyj
	for linux-arm-kernel@lists.infradead.org;
	Fri, 11 Dec 2026 05:25:27 +0000
Received: by mail-pj1-x102e.google.com with SMTP id 98e67ed59e1d1-3b59bcb3301so149217a91.0
        for <linux-arm-kernel@lists.infradead.org>; Thu, 10 Dec 2026 21:25:26 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796966726; x=1797571526; darn=lists.infradead.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=On6dzb4fpRwQkT7pGNF4hyohK66ZpzJlJbEsHiUFMPc=;
        b=wd3KWvMh0p3OMBF/+dBnR2rsgFxsrUbu0X88wHXTeVZnpXMN0+M+fJdNRUj5neJagA
         oRavW2dlyIr+B4ruyHa+V1vGzXd5wsxlyWtAoql9oFZT05ONhO1e2PeurI4RUDAZIukG
         f2jCeDhSMIMKVQMl73szpy9vHm3JzXvvtPvkC0lY3t2Pzey4eeEQY76vlPkPjgO1so/C
         4L3w1BiD9JrP8xLhwNMuEgd8aGfiWChlPPpXTA79fK6cwe5QD7qxz0kE4kEEgK1GxGe1
         KURB4v/XVUHxmEgGPe+Of/dphdIvfeI8y0wc7NVWiWQWOaMps2pWe89ZqdAdPQp+quLs
         YFZQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796966726; x=1797571526;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=On6dzb4fpRwQkT7pGNF4hyohK66ZpzJlJbEsHiUFMPc=;
        b=ujC4uitGSFscFctwUNNg6bW+gckjs7gu16uaZFhEiM7SbNKEjnPmjEsyz/x4OhqCS+
         Mh/EcuGeZ9zWGwzKhd9YeSOnJ/9gPJm5NCzraK54K2MReVdhGZnmAlmewX3569pmOQed
         bzWFRUMXiz5pGyjVsS/vUifCmYAIXeuDHrfjNAnDpTFAmODN4XvmgGFuWtH3ySgAR11L
         1tqbVRmZbxUYPwGKQ4AsJF6h3gzpKr2cxuDNlWIQ7ZDnalWZT5BKCS6ErO80cCzItrru
         0SWI5fJY60U/ma4ULA1YY/U7FuKCFxHSlWsVpK3P4Zr75S7C3LJKzySkVnWzEqJUaBl6
         E8jQ==
X-Forwarded-Encrypted: i=1; AL+hErF8o3ZhMGNF0fblmn9FotEjAh+V96ZDLmN1m9smcBAICug0k4hHgeI0OppkGanfsbICYNc922r8IuLJakeYEFRp@lists.infradead.org
X-Gm-Message-State: AB4q+uG2fH7PNRfRT9pvykHG7qwbyCvIBFlXOJHgsRAOgitrBEJCp6DX
	SQHgvHDaBx9npTknGj/Neu/Kr9tgXQ2CiURfJuEV9VFAbCW/ohKXnY8x
X-Gm-Gg: AZFdTZfU92AvJh7XfAm502DJaHNA0AIsV+cl4qZNa1ONNi+fHDWk7aZKMB8NuF4GYlM
	GMWwyiTzP3jRtySbIQa6WtAwUKUEAdMJTyZUTkyggrpPWrMRomSbbfP2iYhspHHAGKaD1+iWnXI
	zkocdcfkg6JQq4DZj13RQP4sUdcs+kAwsdMDdB/Pzzi4CvEH4ux2krfqMVAGkO2Z3DCTmqlKTdS
	RhtsySPheCzgDNxXpmWrKUgJWk1iyzmdTN+TiTCyDk2L1oLiXwagAyp9NUOY6lFclgZk6DutpYJ
	s0wMyPAgb2bqFffqCPhdCm+2Ptde2wyh2S0uwdxTeZq7bThXe4KvGLVhlTGpTj+whapvYHS9MMt
	vU4MM5qQU11GLb3u+yx/L6E+qq+fXetd+Y90yhevDGSskb8Xfz8T3vsYvlfXr6QepzKms4B+KI1
	XDb+vTJnuO4mXeRF6VOeDmdMDNxcJ0y5oIxGkpq3Ph7qzIFAgGWpitLybhgt6Sd17kvZyZVdDtY
	h0jYy57PW79PlHRMLo1ZAA1N/eKFXx0rJWpV0IgheKiMw0pLnFPyW9iGQ9fsUfagldV/hlSUjJi
	G3skiZ9vXPZ65tc1YrbzGlbk8J92qJYF4kzTw5idPaU/80r9dr4oGab1h6hWYWl7Bynf9B+hI2p
	vtawIsZdZyg==
X-Received: by 2002:a17:90b:4c0d:b0:3b1:bd6d:fcc2 with SMTP id 98e67ed59e1d1-3b8c311ca5amr357856a91.40.1796966725688;
        Thu, 10 Dec 2026 21:25:25 -0800 (PST)
Received: from [172.19.1.47] (60-250-196-139.hinet-ip.hinet.net. [60.250.196.139])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b8bf002b59sm1453982a91.4.2026.12.10.21.25.23
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Thu, 10 Dec 2026 21:25:25 -0800 (PST)
Message-ID: <64170943-95eb-465e-ac34-e2bcbaabb568@gmail.com>
Date: Fri, 11 Dec 2026 13:25:21 +0800
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH 2/3] spi: ma35d1-qspi: reschedule during long PIO
 transfers
To: Mark Brown <broonie@kernel.org>, Miquel Raynal <miquel.raynal@bootlin.com>
Cc: Jacky Huang <ychuang3@nuvoton.com>, Shan-Chun Hung <schung@nuvoton.com>,
 Thomas Petazzoni <thomas.petazzoni@bootlin.com>,
 Steam Lin <stlin2@winbond.com>, linux-spi@vger.kernel.org,
 linux-arm-kernel@lists.infradead.org, linux-kernel@vger.kernel.org
References: <20261118-winbond-upstreaming-ma35d1-qspi-cont-read-fix-v1-0-e5066ad2efe3@bootlin.com>
 <20261118-winbond-upstreaming-ma35d1-qspi-cont-read-fix-v1-2-e5066ad2efe3@bootlin.com>
 <179692142444.176092.15328537165369399840.b4-review@b4>
Content-Language: en-US
From: Jacky Huang <ychuang570808@gmail.com>
In-Reply-To: <179692142444.176092.15328537165369399840.b4-review@b4>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261210_212526_666874_8D5C1CEC 
X-CRM114-Status: GOOD (  17.29  )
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

Hi Mark,

Thanks for taking a look. I agree that the condition won't be reached on 
the regular
SPI message path, where the core splits transfers into chunks of at most 
4 KiB.

For supported SPI-mem operations with native CS, spi_mem_exec_op() calls the
controller's ->exec_op() directly, bypassing that splitting. With patch 
1/3 applied,
the driver passes the entire data phase to nuvoton_qspi_txrx(), so a 
data phase
larger than 4 KiB can reach i == 4096 and call cond_resched().

Since that's the path this patch is meant to cover, I think the code can 
stay as is.


Best regards,
Jacky Huang


