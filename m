Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9072B606A31A
	for <linux-arm-kernel@archiver.kernel.org>; Sun, 20 Dec 2026 14:44:58 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=DOinJ2dQ;
	dkim=pass (2048-bit key) header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=i8kUsSY/
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Type:MIME-Version:
	Message-ID:Date:References:In-Reply-To:Subject:Cc:To:From:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=QiVhCGoJwJqHHU9//L7EJxy0PkvL/+hjL6qWdn2kHcA=; b=DOinJ2dQ38aZWeU+P6Z3lq6wFV
	qOwxE1E9de+S1qk+1lUxz2sBBtxzHlc3f+5sJllhdAh+cDuzM9L/Ja5OHlsiYMXNJz1eADxU4AhTW
	I0Zjvyal6JtbmBHYGHw4k8OMJnScjOzf8BwedZXif948ndCl/6RTk6Ul0S9oxjfD+E6usJqNZhUnU
	fzVYULB7hl9Fw1NipYkcsZE3dw3zb4x/J2bePcxgqN4rnT0GQ1YqJp4Hi1W3ECaBDpYLyMdSsMdXg
	29zR9KCCmvTr1z9SS8Nat+jk79QDqTX3mQ2k8ymIrRm+/5PhGfiXRJeWItZXlldcPBRQI+zTOlXgI
	utitDvCw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfI9c-00000006MLZ-0JIJ;
	Sun, 20 Dec 2026 14:44:52 +0000
Received: from mail-wm1-x336.google.com ([2a00:1450:4864:20::336])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfI9Y-00000006MKe-1uqp
	for linux-arm-kernel@lists.infradead.org;
	Sun, 20 Dec 2026 14:44:49 +0000
Received: by mail-wm1-x336.google.com with SMTP id 5b1f17b1804b1-4bce42696e3so31428355e9.0
        for <linux-arm-kernel@lists.infradead.org>; Sun, 20 Dec 2026 06:44:47 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=baylibre.com; s=google; t=1797777886; x=1798382686; darn=lists.infradead.org;
        h=content-type:mime-version:message-id:date:references:in-reply-to
         :subject:cc:to:from:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=QiVhCGoJwJqHHU9//L7EJxy0PkvL/+hjL6qWdn2kHcA=;
        b=i8kUsSY/Gtfay3fClfJ1b7rX2rV0U62p1hczoPJPSi9tm7fYHsCmRXzl3cix4jCGxJ
         AG3wJmank+100Ci/93DkhP0AJyOc2NrpDz1A5CDE/NVBxA5gD2ROhG58qnhKet0TZlwt
         cM9/bziv7Yes2UjqtF2ot+juuc2szQohCmLCOJRCHqA3fWAqS6vwSzKVNXVj1syR/gJO
         9txRQo97e6MtfYm+UvEfHTJzFffIfg5oxEhrRL7GVXR5qxDSHvmFiLauGAZyuDwAtzq4
         +boXnWnpn+S2GbWsdi4l24VR5LLJT5QniYCPdKcy+ykVcDQm5ZFdXmBlwBzC3A6hAJUA
         ogGA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797777886; x=1798382686;
        h=content-type:mime-version:message-id:date:references:in-reply-to
         :subject:cc:to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=QiVhCGoJwJqHHU9//L7EJxy0PkvL/+hjL6qWdn2kHcA=;
        b=c5d70T4U9hCWtrDSxCDcRJTs71Na2Nqiy1OiHyWLe9hNvXXVFpUHK7qVh9mUatJP1X
         ReaR34Rs0T8f3rVrl+CreMDATAcrUsR5MVCILlALmOjvWFKURvvIfWx7RqjjzY9+SPOh
         ISh8ijmNxCkBtE9BQuIsxPouKb9dmpm8Ib6yBarq7zDytezNGbWshou8hCk5N3K36rro
         EuGw9Z3pdqEIJ8oAYpOCFY29ORiJL7xE9vQUqTVtGWdL5IQXr75SVWpdR5EnnA4cAHGp
         b/FncKJHhFMtJJhDOzRgM/Vyq8W1wwMo+2ZBLXPhB4Drhc0jdtcuNYEVMjPmlaVXv1cB
         7ZPA==
X-Forwarded-Encrypted: i=1; AL+hErGg4jSSSWVn0gLIqOG4Vo+1SiH05Bx7FhW7qjPPH9rVn6o7wGVV2/kGUAl0Shbd1KLjHLurS+v58HEfOcdiJGEq@lists.infradead.org
X-Gm-Message-State: AB4q+uE8JMzMRGG4hc9hRVDphhrGlNjl15a8LGDOMjrQYgE8SWcjHdR8
	KjyNd/vlj4xlA2+G7RLONL1EHBJn/QRREWiTzCnchNL1nTz2smHuAOk5X6NNwyUgmyU=
X-Gm-Gg: AZFdTZcSHQ7ZqI7Na8DW+IHirP/OHAmtsLneI9MjZj/mH7Dp157edHiJmJotKtkobit
	K9wwoM7fibGsm1LZX7Fch4gK6kMvGclG7E1qZ7ArKpbFFZ8g0K1oGRMfxtdQaTrzvmdlXPja5sC
	pbcs5UaVozMGmft/5lhZYdzrd/t3gpCBamXbGzTV+i3dEDH7Lj2cqIuYFjDZyeE+pVQqPff3fOz
	hEcIKU8SG1LKsxFytqFxJHLTGVOoAsb5th13t9baFt/inWj2bCM0zkgaerHysnmire3F0KWBmc+
	ZB7fLf7n1A9/HNn5cilTfxDCS7XhNMVKKNJeYCkMYYfjjU3gmpU0fhNhgE8AZNYLBa7g8Vx+If/
	OZhIVrWOkpM+pmlatkj7Ey39ouJB+Iec8yXSI/+lbJrzKZfmBApS2g8UqdTwpkl09I1AcAvbOms
	ZlZrLPyEoje7uI3ifGF/LALdQg/lsKCxu/mbT1qin64L6GVsDwlNnYEJ9t4vnyjerHX32h5Yt8I
	cyio2lkKb8LsVF2Eb7hqkJI+PmrHPDfmKgnIWAd734Zf8U0d181lZl7xODK+Un4u9D3oaatLw1J
	xtxZ8HPtkqs0224tr7cPY7AADkbcW8YtKymC9LY9NheWvoq+KWsz0/QPo0804KOezt2GBw==
X-Received: by 2002:a05:600c:34d6:b0:4bc:30d2:eaba with SMTP id 5b1f17b1804b1-4bdb24f089emr79769485e9.3.1797777886654;
        Sun, 20 Dec 2026 06:44:46 -0800 (PST)
Received: from localhost (82-67-6-57.subs.proxad.net. [82.67.6.57])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdb1056a43sm117707465e9.14.2026.12.20.06.44.45
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 20 Dec 2026 06:44:46 -0800 (PST)
From: Jerome Brunet <jbrunet@baylibre.com>
To: Valerio Setti <vsetti@baylibre.com>, Liam Girdwood
 <lgirdwood@gmail.com>, Mark Brown <broonie@kernel.org>, Rob Herring
 <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley
 <conor+dt@kernel.org>, Jaroslav Kysela <perex@perex.cz>, Takashi Iwai
 <tiwai@suse.com>, Neil Armstrong <neil.armstrong@linaro.org>, Kevin Hilman
 <khilman@baylibre.com>, Martin Blumenstingl
 <martin.blumenstingl@googlemail.com>
Cc: Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>,
 linux-sound@vger.kernel.org, devicetree@vger.kernel.org,
 linux-arm-kernel@lists.infradead.org, linux-amlogic@lists.infradead.org,
 Valerio Setti <vsetti@baylibre.com>
Subject: Re: [PATCH 0/2] ASoC: meson: audin: extend register range to 1KB
In-Reply-To: <20261217-audin-increase-reg-range-v1-0-701446172a8a@baylibre.com>
References: <20261217-audin-increase-reg-range-v1-0-701446172a8a@baylibre.com>
Date: Sun, 20 Dec 2026 15:44:45 +0100
Message-ID: <1jmrq02eqq.fsf@starbuckisacylon.baylibre.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261220_064448_502684_30726BCC 
X-CRM114-Status: UNSURE (   9.80  )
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
X-Spam-Status: No, score=-12.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Thu 17 Dec 2026 at 11:53, Valerio Setti <vsetti@baylibre.com> wrote:

> Following an offline discussion with Amlogic engineers, it turned out that
> AUDIN actually takes the full 1KB range, not 0x148 as it was originally
> proposed when AUDIN driver was introduced [1].
>
> This work has been tested on 'broonie/for-7.5' because [1] has already
> been merged there.
>
> A big thanks to Martin for the help in gathering this information from
> the Amlogic team.
>
> [1] https://lore.kernel.org/all/20261018-audin-v5-0-4b8cc13a1b22@baylibre.com/
>
> Signed-off-by: Valerio Setti <vsetti@baylibre.com>

Reviewed-by: Jerome Brunet <jbrunet@baylibre.com>

