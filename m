Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 15C37606A31A
	for <linux-arm-kernel@archiver.kernel.org>; Fri, 11 Dec 2026 11:44:32 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=OSfHjT+S;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=xCxGvD2C
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:In-Reply-To:From:References:Cc:To:Subject:MIME-Version:Date:
	Message-ID:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=MEmUZ15bndFxktT1DRp/CGFifDT6JN9RGs/91UboRLg=; b=OSfHjT+SxrmCWP
	6AB93zCrv/+EUeH28ztlP4oZzX8oDEiV9HAVFq/cYqnolqbzyCqDPS95x6GtjlgJRkPH2HDnqBRRN
	2wU/ICucXotGsSqoTsoBK9Q5IGsrdPdRDDjn8F1t/GcS806LocEKac0M1t24T5biQLJWte5T5IPgh
	0yr/Xy4y1+ENVBlrg8dt1G7Jthmf02ehG3+jdMW5AoqK9588IiEiOxISMlIR4XpY7F7gsV+J9QJUP
	Dr4XsQlfj0Q5ePg/792ipWmCHgKMDIsSZY/O75iOudm12gf49gXfd/b+FgyKnBs36DtVvi0t4qqe/
	oeZ4z1hgslO2QJopeveQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbz31-00000000b88-1Lsz;
	Fri, 11 Dec 2026 11:44:23 +0000
Received: from mail-wm1-x330.google.com ([2a00:1450:4864:20::330])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbz2y-00000000b7Q-32ZL
	for linux-arm-kernel@lists.infradead.org;
	Fri, 11 Dec 2026 11:44:22 +0000
Received: by mail-wm1-x330.google.com with SMTP id 5b1f17b1804b1-4ba013938d7so7073555e9.2
        for <linux-arm-kernel@lists.infradead.org>; Fri, 11 Dec 2026 03:44:20 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1796989459; x=1797594259; darn=lists.infradead.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=MEmUZ15bndFxktT1DRp/CGFifDT6JN9RGs/91UboRLg=;
        b=xCxGvD2CNLuUJIuocv8jA0c1cTRriYJbRdY1q4dVDfPVmR6nRqRFG/RKODFG4RnYbd
         oNwh+cVhlXGNSjKOAKKb60fN03Xd33JoE7gsYmXrC6fzASyOtHjhz/pfEI6I95elzWUl
         02pAXTfXJ00OYB1PmEHFuDXc3m84auIF/IdDU0UML+z0JYn0W09KGOo73FV3CdRF5jIQ
         ML2IR2pCTxrZSMjBAInGtaO//n8uGLyA2jG40RSfTYDRcroCrwb4RJqRpjIjvO07aHGC
         ILfdbUSZb+IpsjoILpnUXXh7XedomlwJZROmYAlicXDmfG3nu55rlYH5TqOlPoIC05hn
         kahw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796989459; x=1797594259;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=MEmUZ15bndFxktT1DRp/CGFifDT6JN9RGs/91UboRLg=;
        b=vBGPIeoCZ1thva1qCFCHklaPtYmwZDMfSVdTm5HZI9R99JE/a2lgTvmIQhHCQK9Ab7
         jOcLWZtbq4gY4IJYloq71dhgNQ3nAZDpvCCVnVyIKtNqKdYa/GbMKIjd1drm4kD4j1sh
         P8ZfHdU8rljuHf1J6M2mjZGAstl4gpm7SmZwWEs8byvnVHoSWS6Tf5+inzho9h+64Jsy
         JsHBVwPyEPO8A94dJHZv6Af5Y3GQPZ6sxVfIryrtyeeQDa4rG2WiHraLNG8NxLaRp2jG
         KjebdLy2JxDoDlr+VNgxUjpILMIfF7WovFO0ikAsRb6Vz07S3p33DZ0Xi9R2upCyHP+S
         yeaw==
X-Forwarded-Encrypted: i=1; AL+hErEGygKmUnMK7YZ5AWOKmAE84RUwE1XetF5BW8VKdTSARyRr2VLyKzh3nd+H069PmNV3e596JP4AH2sWxenybdbr@lists.infradead.org
X-Gm-Message-State: APuU4Z+AJ9opJSqrhz1LLpRN5EYsqtxwBFFcz/Y2F0hLAYnTU9cv3MC1
	6MYjWeq/EjLLh0womP5a9u93KowMgJ9279E6jxjV/zPKdZO5fFvhCyw7PWm8qF/XBjPNGNfBrlu
	GGPr64V0=
X-Gm-Gg: AZFdTZfngKJ1j2f0JAGHooqjF/Xm4h0yZPh9iZx867OZ1WSAoSgZ0PK7jvE9/qU+Nst
	LtfS8FT35iNKTVaYNZDBeQyc81n0flQmNLeHEfUMQ0FIO2KT3TwRTtvWVzXlkM1OebwBugbNtkT
	KyVSl6jifots2PEVW5N4IZKfUBMyxT+MoBv8B0Ysl2cwhbXi0xSslGojT5NL6f52eaWJSXoyo2z
	MMbLX14PhNy/Ug1z5ERua6vKpZtMWfS6SRTWsiIxjMB/7YpDOnKpsBOV7jKuzOdFfNpN3KbqccF
	5dxYSEXOhk3Jtwe3pJ9KLgNwPwkFONNaBhLbmMG9LsdVYDVbA86rXnYi4jHpQ4z+xxtXEXNGxib
	XTXA7wULZ9D31ieMiHlRuml2dT5qI9AnAjvqKRQjtIlvV2KaUJU4Q6lwQJGTOIDCvRddFjVhM1b
	KyJII8MTfcKXxVIa4EUElo/byJsKBOdYVTWz21xftzVQSuCS8P1srqAeVBBzsL7pxz+ft7vXdBF
	XNs8E9d3mE+TDiIQc5JSOOp/wYWTHxARdqkD3x7q1Oqb4gsQuCd5Xek7BP7p51l+qtZMcEPnZuT
	2Bn+JUJlO0pxIV1JaVhVqsCFZ0s7zaA+sXT2nR8=
X-Received: by 2002:a05:600c:c0c9:b0:4bb:a60e:a316 with SMTP id 5b1f17b1804b1-4bc27a20122mr36262265e9.12.1796989458794;
        Fri, 11 Dec 2026 03:44:18 -0800 (PST)
Received: from [10.11.12.111] ([79.115.63.240])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc27bf1a3asm41071955e9.1.2026.12.11.03.44.17
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Fri, 11 Dec 2026 03:44:18 -0800 (PST)
Message-ID: <67456838-60e7-4789-877c-fde9e922c621@linaro.org>
Date: Fri, 11 Dec 2026 13:44:16 +0200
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
X-CRM114-CacheID: sfid-20261211_034420_821982_3099EACF 
X-CRM114-Status: UNSURE (   8.76  )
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
X-Spam-Status: No, score=-13.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS,USER_AGENT_SANE_1 autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1


Thanks for addressing all the v3 comments!

On 12/11/26 4:56 AM, Douglas Anderson wrote:

cut

> +  Conventions will be supported with a small number of properties specified
> +  for each mailbox.

Nit: a short mapping from the conventions to the properties would help
DT writers, e.g.:
  1 (RX):            google,rx-payload-words = <N>
  2 (TX):            no property
  3 (half-duplex):   google,rx-payload-words = <N>
  4 (queued RX):     google,rx-queue-payload-words = <N>
  5 (queued TX):     google,tx-queue-payload-words = <N>


cut

> +    properties:
> +      reg:
> +        items:
> +          - items:
> +              - multipleOf: 0x1000
> +                description:
> +                  0x1000-byte aligned offset of this mailbox's client register
> +                  window within the region mapped by `ranges`, matching the
> +                  mailbox's index in the array.
> +              - description:
> +                  Size of this mailbox's client register window.

Nit: since the windows are 0x1000 apart, "maximum: 0x1000" here would
catch an oversized window in the schema rather than at probe time.

Reviewed-by: Tudor Ambarus <tudor.ambarus@linaro.org>

