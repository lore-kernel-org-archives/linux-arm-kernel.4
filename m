Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 82653606A31A
	for <linux-arm-kernel@archiver.kernel.org>; Fri, 11 Dec 2026 11:55:33 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=xzeB3C5R;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=EJ14XG9R
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:In-Reply-To:From:References:Cc:To:Subject:MIME-Version:Date:
	Message-ID:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=YJgsxcmW5yPen62CFlaRwsGzuYtECg6BjTjtBdQYfck=; b=xzeB3C5Rsa6HC2
	4eUaTT1u9Kjx69+aPUqmV1gndSmoVMEOJNKbfeVtCxHG89pbSo21m+9Y6Iqlj1XkLKO+PnT4q3Mw+
	hCvseLLsqdVMQKkZHQyjnzqv67oqjV5QeBqC7VrNFEHfmPFRzJrVbTN39dVJWkPER6RKOxEeBQxRX
	Si7TgejTAInLS1XZRciW0N4aFq1ZEWE5DlGOpTbi7PeD/8wVsLO3yvKUTvPjdicWYtKU+s1XAaxdl
	X8r0n/5nZSijNMgwfpb5W70JetwjPlemcd892wjxxSFX4YgE5gBkR+luMY/gq5OrzzTottw8UQvTZ
	muyOgILWVV1Bomvw3IMw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbzDh-00000000c86-0jjG;
	Fri, 11 Dec 2026 11:55:25 +0000
Received: from mail-wr1-x42d.google.com ([2a00:1450:4864:20::42d])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbzDe-00000000c74-28iz
	for linux-arm-kernel@lists.infradead.org;
	Fri, 11 Dec 2026 11:55:24 +0000
Received: by mail-wr1-x42d.google.com with SMTP id ffacd0b85a97d-4c84abcb7bdso476798f8f.1
        for <linux-arm-kernel@lists.infradead.org>; Fri, 11 Dec 2026 03:55:22 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1796990121; x=1797594921; darn=lists.infradead.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=YJgsxcmW5yPen62CFlaRwsGzuYtECg6BjTjtBdQYfck=;
        b=EJ14XG9RapoTD9522lpKs6bDNu5aqQnaoLY2Gsq+aFGhKv7w7O5MSI0hFB1xj26gKR
         TMogndq5Ma6xrk5YCISwn+wUVKQpwxlV9lQPeikqydq+bZrXvTOmghBgZpbI1Ck1/GPW
         chSNhjqsexFYPBcq7YEmRUhA+Bh1IzosdYR1SO+nwmirR7JB+0VWSbmNH9xpGvmGW8OS
         wEE7Mqz9mgp0zNx9KAjYgKDXXgT9wP1dsqFxawxcbNiW503dHnGs2AgH4OYMOFHtI/bI
         2p9oy/z35N4kFu64v4eVhiho+15VfDvd5z2Yjm78iWZLEQvRQ1I5alSxfUYusxIs7gYW
         dNug==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796990121; x=1797594921;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=YJgsxcmW5yPen62CFlaRwsGzuYtECg6BjTjtBdQYfck=;
        b=0SfSnAm4eAflJCpORojwqDB6E2/cU9tddRLO5CAFnKhGsXO5OO7uwnLCAcvat3m6tm
         NNbABEB/+s1fLXip9QHgxKE4K3x0Z8g5TMX0/LN1U/AD/EN9qqC9R9/AhcLAGcn+vjSP
         DdY3MFyCasj8j4hrVhUWtY+9nFqbHArTShD4RgvIH/PtyoEKSiLqOqbeE+SYWeiyrJQR
         9YulW1ui6psmeVQ/mdLHD5zpe/1BaE5HzqC965VYB9Q0nSMBEVUCGbcNwRV9JLe6oqTb
         0ItksU+4FW553XQsWxKkVJmpVOIVyWSTaaGavvx6m6t6BqxWB2Q+tIzjAjNz4teXSw6i
         EzJA==
X-Forwarded-Encrypted: i=1; AL+hErFqOwE1ZUBE2ww8ci0wtRGQ2BJtEQAYFuQcMPekQsel6JvhDmmhP9sjFkzV7lv3BSEuNbLsHuOUe4aylHsSue3D@lists.infradead.org
X-Gm-Message-State: APuU4Z+n23ZGbq2sqnFFD08S0YpNVJpcosTa2RtuAU87cm4dDvpIo2sx
	VYvszI/heFBTzgdhB0SLPjYhgVTqDuo4xol7tp8wwFk0mL6P93S9XtBJnovYworZsyPI7P+7ISs
	aNXhsDJA=
X-Gm-Gg: AZFdTZdMNh8pBD7Mwl1Po6Bauxz0JGKLReaHVnVdIp1ZiVSk5Hb03aHpPQ+B4goN9WV
	zaar+EVhhO1JIIF540iIOf6q5/CH/dOaTrP4ghxeRZ5zijW3W+u2NVmdepElqNKpcBlKEvtzQkc
	aP1E6Q9NYW23sLnSCSAuFgmKJPqn7NvBFQAY16HHzVT/aROa1OilE95I3/umHp3B7dh/qi55+LJ
	geTs/5uBcfa+9Le0wr5XlFChBGuEui/WM4qb+oED/eKXPcoJAaxK+3kBWaJR5Y4Qx4ctddrwcrb
	N8AnBBRzGfOod6BxeKdhFS1qPkqmNx6WizlpPai5KKtEanod3vDLyxIQ7tsULV0E60XasTTWbpo
	+ne3XDUSUvpGZcH9Q4gP3beRaXp0SVwZHQWXvqe+Xgtn8KUd7KP19+VC/VJ9SAZxGfLqqg1DDGc
	/coAcATRS/gFZx1+Tc1mXl2XHcB4lPz7TRwr4Y8r6VRcUSHLQAtxiTWqcOzIYa1Dxih+lrFptXS
	t/2Yg5dzeKa6sPeiJve/N9E7GwS6Q15QhTYT1SZkpBYo9dZ2lYaOctSdvtsXomvVA8gK5jAXOcA
	JAmoPXYHtaV7hwsM9mcLPzvwReNID/RQSfwcH+UiUylJwipsoXuV56ZhxVK3
X-Received: by 2002:a05:600c:6215:b0:4bb:7e4e:de53 with SMTP id 5b1f17b1804b1-4bc27b6b4a6mr48968155e9.12.1796990120817;
        Fri, 11 Dec 2026 03:55:20 -0800 (PST)
Received: from [10.11.12.111] ([79.115.63.240])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc29f65e3bsm44366225e9.0.2026.12.11.03.55.19
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Fri, 11 Dec 2026 03:55:20 -0800 (PST)
Message-ID: <c1f4e96d-8fdb-4458-b692-4f035fe2f88b@linaro.org>
Date: Fri, 11 Dec 2026 13:55:19 +0200
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v4 3/4] dt-bindings: mailbox: Add Google Laguna MailBox
 Array
To: Douglas Anderson <dianders@chromium.org>,
 Jassi Brar <jassisinghbrar@gmail.com>
Cc: Krzysztof Kozlowski <krzk@kernel.org>,
 Joonwon Kang <joonwonkang@google.com>,
 =?UTF-8?Q?Andr=C3=A9_Draszik?= <andre.draszik@linaro.org>,
 Subhash Jadavani <sjadavani@google.com>, Lucas Wei <lucaswei@google.com>,
 =?UTF-8?Q?Uwe_Kleine-K=C3=B6nig?= <u.kleine-koenig@baylibre.com>,
 Brian Norris <briannorris@chromium.org>,
 Peter Griffin <peter.griffin@linaro.org>, Conor Dooley
 <conor+dt@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>,
 Rob Herring <robh@kernel.org>, devicetree@vger.kernel.org,
 linux-arm-kernel@lists.infradead.org, linux-kernel@vger.kernel.org,
 linux-samsung-soc@vger.kernel.org
References: <20261211025619.3129204-1-dianders@chromium.org>
 <20261210185604.v4.3.Ia186a29119b4b5c409815b755e0c2c3965b0495f@changeid>
Content-Language: en-US
From: Tudor Ambarus <tudor.ambarus@linaro.org>
In-Reply-To: <20261210185604.v4.3.Ia186a29119b4b5c409815b755e0c2c3965b0495f@changeid>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261211_035522_567687_3B3850A5 
X-CRM114-Status: UNSURE (   7.36  )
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
X-Spam-Status: No, score=-8.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_SANE_1 autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1



On 12/11/26 4:56 AM, Douglas Anderson wrote:
> +            mailbox@0 {
> +                reg = <0x0000 0x1000>;
> +                interrupts = <GIC_SPI 250 IRQ_TYPE_LEVEL_HIGH 0>;
> +
> +                #mbox-cells = <0>;
> +
> +                google,tx-queue-payload-words = <4>;
> +            };

Another optional nit, R-b tag stays:
dts-coding-style.rst only asks for blank lines before status and
child nodes; the ones between properties in the example could go.


