Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 624DE606A31A
	for <linux-arm-kernel@archiver.kernel.org>; Mon, 21 Dec 2026 04:23:27 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=NSd2cg0V;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=mdpmTXYU
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:In-Reply-To:Content-Type:
	MIME-Version:References:Message-ID:Subject:Cc:To:From:Date:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=CSLeNnms0uu9ydH/UX9FiGjVsYqJVSPct28k1AjSnho=; b=NSd2cg0VYIGVXqh/Z4vCt6Htw1
	D+Be0aKj0SeNg2WpwAN19tTIaaw+otNMdqWaRJkBxW4bfrnQtOBbj61BPGtNxsA8e0zxzrvFW9kB1
	KpR8wvjGRvSHySMQRSTU8jC28aN+2spF5O6BJa2lAR3gCOiFw053VQvrFVAszHeMHg47POpT5NsFR
	IkXw5W4x3COB/EFBhcH9HRhe+vV+ZAisoaAWvZQwBnMo9djKogox+GlCT4RusQNS/qbBEY1Xjcptj
	Yw1x64w4BsZAeqiu/RNQOr7SnvGvmHcHDEvJkcfBoggrEUINr6RkGGwZYMv8wcDy6mrfEJtxMKFWn
	G5SQ0LZw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfUvf-000000079lV-0Tyf;
	Mon, 21 Dec 2026 04:23:19 +0000
Received: from mail-dy1-x1331.google.com ([2607:f8b0:4864:20::1331])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfUvW-000000079kU-1cYi
	for linux-arm-kernel@lists.infradead.org;
	Mon, 21 Dec 2026 04:23:18 +0000
Received: by mail-dy1-x1331.google.com with SMTP id 5a478bee46e88-3282db206d3so9763551eec.0
        for <linux-arm-kernel@lists.infradead.org>; Sun, 20 Dec 2026 20:23:09 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1797826989; x=1798431789; darn=lists.infradead.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=CSLeNnms0uu9ydH/UX9FiGjVsYqJVSPct28k1AjSnho=;
        b=mdpmTXYUoazv33G6riVp/DDAhnyArWc5xnteOGFDgKocVJypcBaca983BRPXi2zjad
         oZrk7wlxCYmHrom+LjeoZhfYUGoljQfmo0/i0Jh3WsA1RU/EyntcViwhJP+qw8RTg/6E
         lNpU2GcjEbiMocP0iRsp1ECFWS1k3pZNC2xSfcU3wseumPM0s3KximokxjM1ZaVUbmJR
         Igfu2+4T0mUmM1tMVow3kKzikQqigpfnLBMVLdywPsbvCsNTkeQHG6IxcVp7bh1edWYe
         DSq/vYl6dI6QWUfYc3V8hM3Rgr5FGxTv5DMqQWxNEFZsPzvXp1IlCM54u/J49zWg9HaW
         gNGg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797826989; x=1798431789;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=CSLeNnms0uu9ydH/UX9FiGjVsYqJVSPct28k1AjSnho=;
        b=OrGkHgwjY2+BW1KUF28biDbDdK1p26RZciAWREdn9xeQE5Wm5y3lmAD89/pV+LiYRf
         bm2NjF9UNBbVb67nMMdhhJ0lyWAp1x4t+/5re16wrYV+NeOs6g7YEIt9iAGrfyOuF4L3
         ptoWLNpEok2g7OfoAYhFroX9MMhHJ2nNg46tK9pPTXfPvZxgRSVYBqhBDI96m1yVYImX
         pQRXSTyxt2A5vPfbJEQk8+C/fuLXRjeo16XX0XtSGSQKgWMW1w0fWJtKLcclZE41iYsL
         1eHSai0GMbV+lCGklqUF+SJ1j2LDfvwgusA1Qoerqt2NTjcxWFjUl941ZMJ1xORXK/gL
         rbrA==
X-Forwarded-Encrypted: i=1; AL+hErGbb8P8o+fAie6BwEF8PaxxvKSvBP34gd3tKuk/CO9dREL2CPbWnYMpXZyCotrs99ERsNsW0J0ZQJ/OiUUxQLE/@lists.infradead.org
X-Gm-Message-State: AB4q+uGIxG6zDhvAsZRlq4c61jv/kwvczWnxFcmsEyxvtZJWCeRUS2cE
	BjVpdZLCDwOBkIFl7GmGo/L29NfzlGWdSuD5YpZNKJyW1bSXMSEEWBI0trYeGt2XmRE=
X-Gm-Gg: AZFdTZfbmk6/buj9mS1yfN4Lj64Nw8uhxARdVPbp+hT6XvmrOv2RPUXuqhnGljO6eD9
	gs1NMa7cywu3own7mjZ+QMmIYjViYT8kK+nDZ50D5tCx86lvwO0bp/zsTiZEPWMYdhOaLAwaHke
	QUDMuKC2+rAxsZhxQKvwxmCIkCkq1n1+CO5TDLAEGt8wMlT+Fs1LcMsVEAdSTFMEtbmIMlJgajh
	rcsvnhj6JtixWrezus3sdwr+5FaSuxA0rtcNEE7NNPh94zdNu2bfSzS2TJCVMgxurRNivi7sjR8
	BxB4qF8UyiwCipDHlNov/ocAOOQ7sAGQv++/HzurM5hnIMTybsFL7HtDFLIsCvHMg4AUIBz4rlv
	ERn8UdHVsfbKODC25W2MPo9Dz4CoW7JzCJqXbrRbxsg18rFOMicdUNHaWwOjSAulan33BmbMNbm
	6I17HY3y95T9xrcmFmwSLkocMXO8ffBMWdFtDQWrXGce6FF0NUHpH5pc+j/y3ZFlqz3FAZOdu0H
	qnRw6tNLNmHeIPTVkPnAWsKFUNJ5HkWYyQ7047vH6VOQbTNkC3PsKo6VjIO0w6IWp11pHcqbqZk
	REA47yPIsZSBrsKJwhYYlGIX7VQ9II7J+IPNzrE8dJW29dtJ4zk=
X-Received: by 2002:a05:7300:6da6:b0:38a:b193:6151 with SMTP id 5a478bee46e88-38ab1936342mr5068018eec.9.1797826988431;
        Sun, 20 Dec 2026 20:23:08 -0800 (PST)
Received: from localhost ([122.172.87.76])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a9a363e7csm20587670eec.17.2026.12.20.20.23.07
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 20 Dec 2026 20:23:07 -0800 (PST)
Date: Mon, 21 Dec 2026 09:53:05 +0530
From: Viresh Kumar <viresh.kumar@linaro.org>
To: Aditya Choudhury <mail@inferno0230.in>
Cc: Bjorn Andersson <andersson@kernel.org>,
	Konrad Dybcio <konradybcio@kernel.org>,
	Abel Vesa <abelvesa@kernel.org>, Vinod Koul <vkoul@kernel.org>,
	Neil Armstrong <neil.armstrong@linaro.org>,
	Manivannan Sadhasivam <mani@kernel.org>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Thomas Gleixner <tglx@kernel.org>, Radu Rendec <radu@rendec.net>,
	Will Deacon <will@kernel.org>, Robin Murphy <robin.murphy@arm.com>,
	"Joerg Roedel (AMD)" <joro@8bytes.org>,
	Jassi Brar <jassisinghbrar@gmail.com>,
	Srinivas Kandagatla <srini@kernel.org>,
	Amit Kucheria <amitk@kernel.org>,
	Thara Gopinath <thara.gopinath@gmail.com>,
	"Rafael J. Wysocki" <rafael@kernel.org>,
	Daniel Lezcano <daniel.lezcano@kernel.org>,
	Zhang Rui <rui.zhang@intel.com>, Lukasz Luba <lukasz.luba@arm.com>,
	Herbert Xu <herbert@gondor.apana.org.au>,
	"David S. Miller" <davem@davemloft.net>,
	Robert Marko <robimarko@gmail.com>,
	Guru Das Srinagesh <linux@gurudas.dev>,
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	Wesley Cheng <quic_wcheng@quicinc.com>,
	Frank Li <Frank.Li@kernel.org>,
	Bartosz Golaszewski <brgl@kernel.org>,
	Krzysztof Kozlowski <krzk@kernel.org>,
	Georgi Djakov <djakov@kernel.org>, Ulf Hansson <ulfh@kernel.org>,
	linux-arm-msm@vger.kernel.org, linux-phy@lists.infradead.org,
	devicetree@vger.kernel.org, linux-kernel@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org, iommu@lists.linux.dev,
	linux-pm@vger.kernel.org, linux-crypto@vger.kernel.org,
	linux-usb@vger.kernel.org, dmaengine@vger.kernel.org,
	linux-mmc@vger.kernel.org,
	Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
Subject: Re: [PATCH v3 14/23] dt-bindings: cpufreq: qcom-hw: document Camano
 CPUFREQ Hardware
Message-ID: <ayipqeqQNUI4ANQJ@vireshk-B250M-D3H>
References: <20261218-sm7550-soc-id-v1-v3-0-33971f121835@inferno0230.in>
 <20261218-sm7550-soc-id-v1-v3-14-33971f121835@inferno0230.in>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261218-sm7550-soc-id-v1-v3-14-33971f121835@inferno0230.in>
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261220_202310_421128_5E41D2A8 
X-CRM114-Status: GOOD (  10.73  )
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
X-Spam-Status: No, score=-17.5 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 18-12-26, 12:25, Aditya Choudhury wrote:
> Document the CPUFREQ Hardware on the Camano SoC.
> 
> Reviewed-by: Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
> Signed-off-by: Aditya Choudhury <mail@inferno0230.in>
> ---
>  Documentation/devicetree/bindings/cpufreq/cpufreq-qcom-hw.yaml | 2 ++
>  1 file changed, 2 insertions(+)

Acked-by: Viresh Kumar <viresh.kumar@linaro.org>

-- 
viresh

