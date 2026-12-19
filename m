Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 52BA3606A32D
	for <linux-arm-kernel@archiver.kernel.org>; Sat, 19 Dec 2026 07:17:21 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=GfWd1XVg;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=acoAO3++
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:In-Reply-To:From:References:Cc:To:Subject:MIME-Version:Date:
	Message-ID:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=VP2d0w+tQnMeXkYO3i4fBqwIuj6/hh5o0A9ODFK4vnU=; b=GfWd1XVgE8/0zr
	jIPW2OSoV5lcIXS9XdReHcWXnH/OHghQeaD9avf9JG285yOn+YDuSxKfL4ZJ6oYU6p/BCh+HnvLJ5
	xU9DFfq4XXv6ZvgR6UPBdPK8nZ4EBU5JMv5vdtzAxjhnWbcs0rZTAi/4jUgje2fcoVrFSEUDptdBQ
	ByuBfKxhXhk6nTBya/zyYaFv+mqba+Epa5vyObwtqlhEZ6RMcRXN34DyGV+3A66Sz7/WX6INZGgQ3
	t+OQNcLiSDSfrmMGWN/YH7iBPZPXAmew+iI+wBMgnIBCVrHHeEwUHdcTmDiaD6S0/Um0USl5aFXHz
	5osCMBHgagFGtCgRtwjA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeogm-00000004GRD-1mjb;
	Sat, 19 Dec 2026 07:17:08 +0000
Received: from mail-wr1-x430.google.com ([2a00:1450:4864:20::430])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeogj-00000004GQt-2LkI
	for linux-arm-kernel@lists.infradead.org;
	Sat, 19 Dec 2026 07:17:07 +0000
Received: by mail-wr1-x430.google.com with SMTP id ffacd0b85a97d-4ebf0a48c3aso1544663f8f.0
        for <linux-arm-kernel@lists.infradead.org>; Fri, 18 Dec 2026 23:17:04 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1797664624; x=1798269424; darn=lists.infradead.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=VP2d0w+tQnMeXkYO3i4fBqwIuj6/hh5o0A9ODFK4vnU=;
        b=acoAO3++MRnWQKuqRhxfXtJKdlIgqtHCL0qR3g7c/EnXbMjgU05PH5Q32ZbsnRouo8
         QYifLWxXw+T57RhaRYBgHtB3ap96Kv1FuTb2nA8LDnt+zG67U33F/W+B/tidUGX/jfoo
         G/PZRt4xg1/yKVi+jLmQF4kpRBQl8K72rPwRRMhUXp9vUqLt4Z8e2BYY+/BA40m7QjVu
         M01MQkRXLdc5NDmX1G/5UFG+KPvfDlpu/LJF+vAFPM9dHSeOnI6z2KpX5PT0YyjsHLRM
         y7XwOeeAZHWkKMBlDioC/49sXLZwTUhHem0CX9+Q5Z4INTNqrm0tvn8uOfKnn0MFB12a
         otfQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797664624; x=1798269424;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=VP2d0w+tQnMeXkYO3i4fBqwIuj6/hh5o0A9ODFK4vnU=;
        b=pOaCM5BBvS9bbhLwOO9etIpGg481FvGSGTJryxyR4lGyQd/1ZcRoS3elNheU7mLBL3
         rO/dbhhBdycaZvpWImWWauka+CpzEozRpG8pRVTBPibD4lElvHGtjmhzqXc9bBpbZYCx
         /x148v7MtdRejH8kMV5I736oIMxQ/3RZWHiSiK8FdtrZpT8XbzTGno+B8qxm4fjFk9EY
         o6nYJG2yb8OYtNrfZYhy+in5I0p2E4lqH2GcS9JKttHFcq1Dcpkt/f580Yjc27JuHptv
         MJkTRiuPgVxdyKRZ7kCUsEiffetxxd06nBxlh+nNICM0q9qs42JFnnCDS0QGD6yQo7KI
         /smw==
X-Forwarded-Encrypted: i=1; AL+hErFYLt9wPrkK8i7fRWsH6xa4sKwCVnTTt46la1593GNoHoECX469E0I/ar0gtPdOOyfJACUZUjZ/amwOrIN1vfRx@lists.infradead.org
X-Gm-Message-State: AB4q+uH5tTYOMxAqBWejcQ9TQpxu1mIWoLZva6+wxtlOO0bfm+//Wk5y
	4PFH6SXvlBIRhf8x6Qxs0RRFiuVIp47TbedqJGdqrz3c2tXi7JLjBjWELmaCUoSaEJ4=
X-Gm-Gg: AZFdTZdNYKWkG2TKe9aDwLynp7k0+A0DvO5aDUgFVmOepbqHcSzupMdKMwcrzulYOeH
	SW0kQ3TduZMtiV9wzA2SFFNxijG3GVIvQ+NaOoa6pTtamhCUVUkQMzLq2W085OzhHJ3hcvsB87x
	NejdoQbf96riEOZSbW5WNRMQlh5TKRjX42iPlcWHSRCGJngSz7aomj59fMJkya9aekLDOIs61/u
	jU5oJDEPRolHHy8+1GASXVWOawBWeayld2umYL9ySwaQ3NeexHBtMRIr3kWC/ErMAJP6NDGYLyO
	/z0enA96Gj0+OJjjQKFx1SeEXiZAkUAPTP3RWKNBuijqQ0LOQEjOtzEyCVZwFm1aUfbOgzNEgs3
	Z1zjtyJpi/7CVmZcCxaS3a++QZ2Sdn5Mmm7IrwC3GcIvB7tln3YdZM7JgR4ZgtSgyUnAe4bRBO7
	TcMh0naSJrrVzj+Rvu1HFawEn/ZTJqZ9rf+mcRK7K4BvUH4ygVERgaZwofwUehQxmW53z6AOOjQ
	gMsdyO1s8v+nwIBiFKat4Cxoblf6awL2CmJw+mbtfqDXQN2IC2AF5HPlw1OwhDPabBvCLIOrsNr
	MfuOwpDFXtq5RaP0tuFUBiX1rnFjgpcEB3FfSekBjeUPPvybFwELG/8/7iNy
X-Received: by 2002:a05:6000:3106:b0:4a6:d298:832c with SMTP id ffacd0b85a97d-4eef6cd2beemr1020972f8f.31.1797664623159;
        Fri, 18 Dec 2026 23:17:03 -0800 (PST)
Received: from [10.11.12.111] ([79.115.63.240])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ef02241455sm1476730f8f.23.2026.12.18.23.17.02
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Fri, 18 Dec 2026 23:17:02 -0800 (PST)
Message-ID: <b05d854c-7238-44e8-9352-5fab3ce94599@linaro.org>
Date: Sat, 19 Dec 2026 09:17:01 +0200
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH] MAINTAINERS: add google-soc mailing list
To: Brian Norris <briannorris@chromium.org>,
 =?UTF-8?Q?Andr=C3=A9_Draszik?= <andre.draszik@linaro.org>
Cc: Krzysztof Kozlowski <krzk@kernel.org>,
 Peter Griffin <peter.griffin@linaro.org>,
 Douglas Anderson <dianders@chromium.org>, Juan Yescas <jyescas@google.com>,
 kernel-team@android.com, google-soc@lists.linux.dev,
 linux-arm-kernel@lists.infradead.org, linux-samsung-soc@vger.kernel.org,
 linux-kernel@vger.kernel.org
References: <20261218-google-soc-list-v1-1-1f8ecc79dc45@linaro.org>
 <ayVn_tMn2vUQ8Z0C@google.com>
Content-Language: en-US
From: Tudor Ambarus <tudor.ambarus@linaro.org>
In-Reply-To: <ayVn_tMn2vUQ8Z0C@google.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261218_231705_625054_802F88B3 
X-CRM114-Status: GOOD (  20.06  )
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
X-Spam-Status: No, score=-18.5 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_SANE_1
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1



On 12/18/26 7:06 PM, Brian Norris wrote:
> On Fri, Dec 18, 2026 at 03:46:45PM +0000, André Draszik wrote:
>> A dedicated mailing list for Google Tensor SoC development is now
>> available at google-soc@lists.linux.dev, archived at
>> https://lore.kernel.org/google-soc.
>>
>> Add google-soc@lists.linux.dev to the GOOGLE TENSOR SoC SUPPORT entry
>> alongside the existing lists.
>>
>> Signed-off-by: André Draszik <andre.draszik@linaro.org>
>> ---
>>  MAINTAINERS | 1 +
>>  1 file changed, 1 insertion(+)
>>
>> diff --git a/MAINTAINERS b/MAINTAINERS
>> index 08f70fe7acaa..409e4e1b0fe7 100644
>> --- a/MAINTAINERS
>> +++ b/MAINTAINERS
>> @@ -11595,6 +11595,7 @@ GOOGLE TENSOR SoC SUPPORT
>>  M:	Peter Griffin <peter.griffin@linaro.org>
>>  R:	André Draszik <andre.draszik@linaro.org>
>>  R:	Tudor Ambarus <tudor.ambarus@linaro.org>
>> +L:	google-soc@lists.linux.dev
>>  L:	linux-arm-kernel@lists.infradead.org (moderated for non-subscribers)
>>  L:	linux-samsung-soc@vger.kernel.org
> 
> Since we'll have two soc lists (Samsung and Google), does that mean it
> doesn't really matter if Google SoC stuff all goes to both, even though
> there's a pretty distinct line between "Tensor built on Samsung designs"
> and "Tensor built on Google designs" SoCs (and therefore drivers, DTs,
> etc)?
> 
> As a developer of "Google SoC" stuff, I don't care -- I probably want to
> see both. But I wonder if a developer/maintainer of "Samsung SoC" stuff
> would think differently about the non-Samsung-Tensor work.
> 
> Or maybe I'm thinking too hard. Information overload is the default, and
> everyone always has to apply their own filtering (manual or automated)
> regardless.
> 
> If we did care though, I suppose we'd want to split the MAINTAINERS
> entries.
+1 for the split, otherwise one ml entry is enough. The idea for a
dedicated google-soc list was to not pollute the linux-samsung-soc
list. Keeping both under the same MAINTAINERS entry defies that.

Also, google-soc is not a subpart of linux-samsung-soc, like
linux-samsung-soc is for linux-arm-kernel.


