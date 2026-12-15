Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1364D606A31D
	for <linux-arm-kernel@archiver.kernel.org>; Tue, 15 Dec 2026 13:42:13 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=DmFbxaWT;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=D9pZL1tv
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:In-Reply-To:From:References:Cc:To:Subject:MIME-Version:Date:
	Message-ID:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=PKJG5j8fAxDJD6zpPO6jaGDNK7HKBgmi3KWhTS6+3Vo=; b=DmFbxaWTJb6wub
	NuL10ZMIU8AfX9QbsJKKDPRm0mPaq98oXjNs/U8X9tdzPkaSP6k9cWvCBamMkj55KKgzsMU3E3rbr
	Ors2KnbBGRZQHEtAHr+YwedwAORZegumv/oIlwnRDHhChQTkRoTdq2tnrTV64ZPkHVpyx+O1Myw0X
	RpW223fMjrW7/2nC8/bo/IcKo2IvnJvrAt9KnX7KGgCj9PXQDbfJYhOKO60V6u7PLEM/YFDSUgiHh
	xAtGzdaYxVrOeYUp4PNkhtAPxJl+sc17ImOW+zd+yQNvmyGdcO+TuZfcsq40aWkmxykj1rh2CVWZs
	Kw3BL4E0OdDSp7b8CTgQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdSn8-0000000AgrL-48pc;
	Tue, 15 Dec 2026 13:42:06 +0000
Received: from mail-wm1-x331.google.com ([2a00:1450:4864:20::331])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdSn4-0000000Agpp-2xrR
	for linux-arm-kernel@lists.infradead.org;
	Tue, 15 Dec 2026 13:42:04 +0000
Received: by mail-wm1-x331.google.com with SMTP id 5b1f17b1804b1-4bcb9d0f8c0so10477965e9.0
        for <linux-arm-kernel@lists.infradead.org>; Tue, 15 Dec 2026 05:42:02 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1797342121; x=1797946921; darn=lists.infradead.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=PKJG5j8fAxDJD6zpPO6jaGDNK7HKBgmi3KWhTS6+3Vo=;
        b=D9pZL1tvxn0SgGARfqt0c/uTl48nZ7Rb1MMXhYIhUYry8umyYvYU6/Dj86AgGcwCe9
         dLVQdV11r/5Zexd7WqUSnHT8nf/piBezpJ6xV8U7Dv3W13/FyNUR8CvabRkClJKe7cGY
         BtJvgaNxWxCiBQ4m2FwvP2PchSfbLODIyKZxEVdmyc8sCZTxgyXBvgO4KuOWmAlVL57i
         oBpOgut9ScMteSHyghKCMbT5qLohMb5EQZxHLRPMeEMlwMRkcinPvkSLt17h6IhHIU0Y
         q4fxediJSpadcORTZuzNAp/A+s1I28VhNA5eulrXHYpbIuiccka4V4k+c89Or7gycPn7
         Xshw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797342121; x=1797946921;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=PKJG5j8fAxDJD6zpPO6jaGDNK7HKBgmi3KWhTS6+3Vo=;
        b=iiZcXX2B6b9UNeOrSnhC82/EGXtuDQmZwf/tx51Kx6oOlVGgvlWP3V8n+bZSCeE8FF
         HDlF34cZC6rU3Wuz/5qG+cT0/0Jf9VBD6t/jh9hxvjr2EJVMqhCAherZ9BE7X5QVbfS/
         d5lDxpT4ha+S11PYv5EYt+1FfbB+naVNqwVYctZMsQDqXLwoQFlsq2Y7k+nLOrQyva4C
         /1Q64xH75Wl236VtM+6rLwE4zHOk9zAEOyCZNziZa6NMUIDKFiMiiCrkl7u/TRxDoRUE
         7IKZRMNx60CXMrFgaQUYWrRU0W+H8r3mm01DkkMQiCSy/CbO47bF40rtiGye1Oam7nLS
         JUAA==
X-Forwarded-Encrypted: i=1; AL+hErHuvxJoQEi/XrZlNo3jhvc805IXObZSqEMC6ZBi0hg0oRPONx2Og0MrMqwGbtS5CjMMpWkMAqM03ufECOV2vUWc@lists.infradead.org
X-Gm-Message-State: AB4q+uGsz4CKyBms9CJkha+46JFs5kP2WGbFMqEub3oN39QKYR5QeTum
	7EQ2Nkwg1jlU5Vy8flQUwa0j7tOv/a6ejiW18BRNfJfQ6ktaqQvFFQ+baNguOx591IvJq1aXi5i
	A2ImBSWQ=
X-Gm-Gg: AZFdTZeCZD0q4GWMJwbAznmvdAGdadPNVqM+EzhcPeuJWe8h+Kp3uFONSDAv26A61VD
	DcddpL1HbQ8SCJWTUabZSIqSUF0Ba/+alKq1xFnMQCmZdBXTAsWy9INeBKI9sfafUMmmCbcvCLr
	Klc86AjWFglmCEoTJz278RmZell36jOf3ExchlkAcv5pQE6rAOahvp0SlNSU9LHjfqz0QopKpQB
	+y7sfUNXDjJr4NDLEjaCpKUsl5bQ2HU1tT1jG6CrxPxsNrH/2RfLNAAliw/ToKXJ/7zI5N2v0th
	SJ8Q/zlN0XkAsnyv7a57mXr9yPTCPCzytUJ3kyBKDrDnOnN2v+N+awp65WECK4KjjrAZV4Hbo4t
	h7bfTez9I3oCffaxceMh/ZhBq81wEdN9FNpDZNIyZBTydoZQQ7XK+ASG97yISH9Wv+Ahp8ZWMYg
	iI7SfpYyY3yNiUxd34ZiyL6Q/57nrjksjVCogZFS8oqIMZw26EjjcvVcT1VD37g3vINIVDvax6b
	OwDSa6IbzCw56KAurDatmJIXWCcBOANx/y3mSzB7GHFp1/+Ng4XF1X+HZhQZIQVL+vforgHO13a
	/M9hS6rb69T70GOVXbHtJ+9A9SxgwNKNitpJq7s7kv1IZ2HYxI9QRPUP48c=
X-Received: by 2002:a05:600c:81c5:b0:4bd:9136:4190 with SMTP id 5b1f17b1804b1-4bd9136433emr9092345e9.11.1797342120676;
        Tue, 15 Dec 2026 05:42:00 -0800 (PST)
Received: from [10.11.12.111] ([79.115.63.240])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bd897b559fsm71511585e9.13.2026.12.15.05.41.59
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Tue, 15 Dec 2026 05:42:00 -0800 (PST)
Message-ID: <ec68bad8-6c04-41bb-a7e7-b7e3d620248b@linaro.org>
Date: Tue, 15 Dec 2026 15:41:58 +0200
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v4 2/7] firmware: samsung: acpm: add TMU set_hysteresis op
To: =?UTF-8?Q?Andr=C3=A9_Draszik?= <andre.draszik@linaro.org>,
 Krzysztof Kozlowski <krzk@kernel.org>,
 Peter Griffin <peter.griffin@linaro.org>,
 Alim Akhtar <alim.akhtar@samsung.com>,
 Bartlomiej Zolnierkiewicz <bzolnier@gmail.com>,
 "Rafael J. Wysocki" <rafael@kernel.org>,
 Daniel Lezcano <daniel.lezcano@kernel.org>, Zhang Rui <rui.zhang@intel.com>,
 Lukasz Luba <lukasz.luba@arm.com>, Alexey Klimov <alexey.klimov@linaro.org>,
 Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>,
 Conor Dooley <conor+dt@kernel.org>
Cc: Christian Loehle <christian.loehle@arm.com>,
 Juan Yescas <jyescas@google.com>, kernel-team@android.com,
 linux-samsung-soc@vger.kernel.org, linux-arm-kernel@lists.infradead.org,
 linux-pm@vger.kernel.org, devicetree@vger.kernel.org,
 linux-kernel@vger.kernel.org
References: <20261215-b4-acpm-tmu-irq-storm-v4-0-46402d9fa4d8@linaro.org>
 <20261215-b4-acpm-tmu-irq-storm-v4-2-46402d9fa4d8@linaro.org>
Content-Language: en-US
From: Tudor Ambarus <tudor.ambarus@linaro.org>
In-Reply-To: <20261215-b4-acpm-tmu-irq-storm-v4-2-46402d9fa4d8@linaro.org>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261215_054202_864259_EB2775AE 
X-CRM114-Status: UNSURE (   7.00  )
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
X-Spam-Status: No, score=-14.2 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS,USER_AGENT_SANE_1 autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1



On 12/15/26 2:57 PM, André Draszik wrote:
> +static int acpm_tmu_set_data(struct acpm_handle *handle,
> +			     unsigned int acpm_chan_id, u8 type, u8 tz,
> +			     const u8 *data, size_t len)

nit: const u8 data[8] would match the ops prototypes.

Fine by me to go via the thermal tree, but I guess it's
Krzysztof to decide:

Reviewed-by: Tudor Ambarus <tudor.ambarus@linaro.org>

