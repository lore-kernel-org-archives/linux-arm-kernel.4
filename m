Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 60CF6606A31D
	for <linux-arm-kernel@archiver.kernel.org>; Thu, 17 Dec 2026 04:35:16 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=P+88EVBo;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=eComyccL
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:In-Reply-To:Content-Type:
	MIME-Version:References:Message-ID:Subject:Cc:To:From:Date:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=RYfHptIyDwS0ahGpdN/vts51ATsiQG66kmT28k2En2k=; b=P+88EVBobbyJh2tIhSugJw8OjE
	O8dMIRb15xw5lJTBMzNADVCxMSvmG8pmaHLykJKhfte24G6Rc56lgCqJpjyWxW2LjvmsHumfSqH8L
	Q9nDcFT2N0ReuFoPU95lZnT/n+V9U3Fud7BStmLsZ4QwmsCeuofsbCyNXd54sOZ3yFp0TzWLngz0+
	JYx1wur/ZTXJbdM7qJ2oSTd30dy4L9zSgHMF6kzFuxk19g7JIvDLJ9YBb5xGY/ky2BekNvj0VgzYT
	E3mQTaJahREjJCjVmyFObyniycMxUmSJSR2mKXaw2nN4gKQ9JQzuUB/6rYq3Maf2tpUdtfA3KmpoQ
	Knd1o1Yw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xe3Cs-0000000FgQN-3JUw;
	Thu, 17 Dec 2026 04:35:06 +0000
Received: from mail-pg1-x52e.google.com ([2607:f8b0:4864:20::52e])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xe3Cp-0000000FgQ1-3AtR
	for linux-arm-kernel@lists.infradead.org;
	Thu, 17 Dec 2026 04:35:05 +0000
Received: by mail-pg1-x52e.google.com with SMTP id 41be03b00d2f7-ce1d97764b4so238805a12.1
        for <linux-arm-kernel@lists.infradead.org>; Wed, 16 Dec 2026 20:35:02 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1797482102; x=1798086902; darn=lists.infradead.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=RYfHptIyDwS0ahGpdN/vts51ATsiQG66kmT28k2En2k=;
        b=eComyccLIp6LFEMKwSJidWer0VyZQ8ZS3IhG1nlW6tRWcOvB5zZO6EnIdqa0yS8RrI
         J6vVZoay3wIT1a9tjltcUf9Rh7sDidxSRo0tmY3T1wspiAecNrPG+VN1aZ75j4DoBR2k
         f90kMkRoRUhYmiPTNx/89vLG3uFGJdqh08amt/KY9YlZ92Yn3W//bIifm4/pVW3DQ4XY
         Kpd33Y84YRf+oK8vIyEt2/VBBnkQBgbP6W2UXnuui5mJ+0ATIJQI2ZHAFuxJKTnPWAoo
         G3TNhN6ludZRRQwt+DdpcMmp1qRMfT+3Z+VkW2HJui2YS6iz3IIUPD4Y1T0682e6abBe
         HqDg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797482102; x=1798086902;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=RYfHptIyDwS0ahGpdN/vts51ATsiQG66kmT28k2En2k=;
        b=aC8VrBqrkUzkGPlVATffDpcRTmLrucIyrEvYZcpCUj2NYz5+rC26GFs7/Fi4cYmks5
         jKOAGG3AViceSNEL6kBF206cebpyV9C4l3mkIYDG0zU4Yh7H+IcsAEiaZ7k+2IXf+pVQ
         +3sXG3E20yFmMVvvK7F6nBzfSz4gkdOiyEwRKAkQYsHjD94fUWRcU3MfcjRRt0aVpV1x
         3Zeq7rwON2EGbni0JSW40eT0ev0WjoxGM8LqQs79jd4mC8dxiAgxGxcMflMJOSiR8Rjr
         Gek+8UDrzXoqnLtsfZTNyv6/YhMoN3hf2bMH22KFuKVpQFRVT1fg5cs0IvWlNurZTM0y
         +kgw==
X-Forwarded-Encrypted: i=1; AL+hErEQZg4n3UPvuW7WeOVfyYcjvQk358XFvfkU/HHAkQBz/MxNAgxUl3JbuLOLvLjnZbCW36LFiyoxxXBbVopYrwpW@lists.infradead.org
X-Gm-Message-State: AB4q+uFJplguvHOq6vTi+xV4ppazSL3HkLT5YIwQipLlTdKT/CBMIich
	6iAis83ARRJN2O4onbuEDcqUFdbFXPyuDZFtJuvw5Bgl2lBhR6GZrHSimFHU6jp6ey0=
X-Gm-Gg: AZFdTZf8XHwFj5AIyEIZcLt2ZzrkHgHiwrtqgM1jugBcP34KauwEl3nP3uMfzoTT4iX
	b0IVW/9W5Sp/xaMkoL42UHGRZ+rc5ZEsvmOgov9mw1Q4oyPKMCA1asjDF9XzFMsdiE58TaPBl80
	OGSkv3GwUuvOCO4WwSx8cbTEOUofO7F62va+37uII4Dhyc3KzHKPRXb9yjHiKw6rUB9Il46Sd85
	TDC+FMi5HmSyJsrnSGGlRksO476NG7s3acxX+zJd/E1LUDS2ejLDB22D1L3r5QND/gLbDT30l23
	1f/Y93mS2Gu34bozQDzXqs8QzwK6wMYtMvrmq1kPTEMF3ewP9h2BxHaJAGvDXFKJOKPz6k3jpuf
	MTd5cW5FG+D4m3hXRDNdjHVj6xlo9QV7CzjG9meZN05aGie+V+GOqDkQIxFaIwwQCPzFh8tNONU
	aGM8GhLH6g0kjrEdlu6+LwysLJjSkE1kqU0yivQJ2zyJfECsek5kmZkglI2BQkHMStGwuQnrI4K
	8tiWrbsN2mLKvipawTBpd59itzeP8srLIZHDNEXLR6yewtuFU3u45dekNblIkCieeehiJBURlYQ
	R6HG0BtIDrvhlUs06+T3s8CRbuUdfqfXU9mn1pzENqHvckg6jcE=
X-Received: by 2002:a05:6a20:2d2c:b0:3fa:cfec:228a with SMTP id adf61e73a8af0-429e97ae2camr708532637.38.1797482101713;
        Wed, 16 Dec 2026 20:35:01 -0800 (PST)
Received: from localhost ([122.172.83.31])
        by smtp.gmail.com with ESMTPSA id 41be03b00d2f7-ce3e6d66eabsm2920858a12.15.2026.12.16.20.35.00
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 20:35:01 -0800 (PST)
Date: Thu, 17 Dec 2026 10:04:58 +0530
From: Viresh Kumar <viresh.kumar@linaro.org>
To: Minwoo Choi <binast.c@proton.me>
Cc: Viresh Kumar <vireshk@kernel.org>, Linus Walleij <linusw@kernel.org>,
	"linux-arm-kernel@lists.infradead.org" <linux-arm-kernel@lists.infradead.org>,
	"soc@lists.linux.dev" <soc@lists.linux.dev>,
	"linux-gpio@vger.kernel.org" <linux-gpio@vger.kernel.org>
Subject: Re: [PATCH] pinctrl: spear: Unprepare PLGPIO clock on IRQ allocation
 failure
Message-ID: <ayNmcoHRRT7szD-2@vireshk-B250M-D3H>
References: <a4Bb3WfUsCMfqR0P7elZci3TMEvFeeFPUo5xFha2LM4b_MiL3aNqQSl7ukf4wxUQEpS3l6mjNJYTKhcarvasRfLai_jBwTZ3rwyPgnrW55c=@proton.me>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <a4Bb3WfUsCMfqR0P7elZci3TMEvFeeFPUo5xFha2LM4b_MiL3aNqQSl7ukf4wxUQEpS3l6mjNJYTKhcarvasRfLai_jBwTZ3rwyPgnrW55c=@proton.me>
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261216_203503_802212_A8493586 
X-CRM114-Status: GOOD (  13.22  )
X-Spam-Score: 1.2 (+)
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
X-Spam-Status: No, score=-17.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 16-12-26, 13:50, Minwoo Choi wrote:
> plgpio_probe() prepares the controller clock before setting up its GPIO
> IRQ parent. If allocating the parent IRQ array fails, the direct
> -ENOMEM return bypasses the existing unprepare_clk cleanup label.
> 
> Set the error code and use that cleanup path so the clock prepare and
> unprepare calls remain balanced.
> 
> An x86_64 QEMU KUnit test forced this allocation failure in the real
> probe function. The test clock prepare count was one before the change
> and zero after it.
> 
> OpenAI Codex assisted with source analysis, code and commit-message
> drafting, and KUnit test preparation. KUnit was run in QEMU.
> 
> Fixes: face7c04b030 ("pinctrl: spear/plgpio: Pass irqchip when adding gpiochip")
> 
> Signed-off-by: Minwoo Choi <binast.c@proton.me>
> ---
>  drivers/pinctrl/spear/pinctrl-plgpio.c | 6 ++++--
>  1 file changed, 4 insertions(+), 2 deletions(-)

Acked-by: Viresh Kumar <viresh.kumar@linaro.org>

-- 
viresh

