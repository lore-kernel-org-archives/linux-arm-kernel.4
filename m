Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 403D6606A31F
	for <linux-arm-kernel@archiver.kernel.org>; Sun,  6 Dec 2026 18:58:40 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=XRNc3dd4;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=VmNJ4O8t
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Type:MIME-Version:
	Message-ID:Date:References:In-Reply-To:Subject:Cc:To:From:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=ke1Eyjwe4S0Men3yrgew3C73fPZRI0DTjV6lP8dGLUU=; b=XRNc3dd4ielnp8UsuU6gWz8fS/
	M+LVZZxsrJZQrD3cRZXws1DakWm1Eh44UKVY3MIAnwCU6Jh/XHNoQ3fuTzrT+ev2k7be/H/3DdO09
	1mt5vBLT6YBX6GQgXYYcwPtduTDTcE6BOPdFGTkpjMqMr1QcDcYG3Y9eKvYGm8AlQruWI0afWbRtr
	8NKne+s8x/ux0l6u0DM4Sl91lG1jV0tUtvkTjKx6DgTIUdbEFSXpMG6HehkPQQ+CpCfswt5wS9JNd
	FmlTibJNHpbsWDSDOzZY0aHg+dxSJEHlLIfe87xhvIgJrYKdcIbogMauJL1WRD5yUmIXi+eF+I1ug
	mPwq/MQg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xaHRM-00000003yUc-1p6t;
	Sun, 06 Dec 2026 18:58:28 +0000
Received: from sea.source.kernel.org ([172.234.252.31])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xaHRL-00000003yUP-1L9h;
	Sun, 06 Dec 2026 18:58:27 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 4A6D641990;
	Sun,  6 Dec 2026 18:58:26 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 80C311F0092B;
	Sun,  6 Dec 2026 18:58:25 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796583506;
	bh=ke1Eyjwe4S0Men3yrgew3C73fPZRI0DTjV6lP8dGLUU=;
	h=From:To:Cc:Subject:In-Reply-To:References:Date;
	b=VmNJ4O8t/22B60rGyd9KMxYRzt1Ar1OWjSD66pgfbqqwLWWwbOIRSm02lMFImYT/R
	 w9OTgmwg3dtksgwvrNfD4XcwyCOU2hd7yR3DXE7gdSLTEQhi/LAyAAWd/CT/0C2uv6
	 XDwrYgxYpCwF8j5Aehp4xsGqxubHqqc/wgftfJpJ3C1ZUId1CG1cprUjlBW5cSKERk
	 elwX21WhH86roIowf66ch6lkZslEPQGWZLUbCFQx8q0bivtnidQoxLYm+oBa3UIvoX
	 ZQt3nsID1lBrS6lO2JqvRxJ0FzUyudrYdOZv/fOHl8A+EdPPIBruzWh8wLMqBYu6sj
	 pEMwWWcRoW8yw==
From: Thomas Gleixner <tglx@kernel.org>
To: Igor Velkov via B4 Relay <devnull+iav.iav.lv@kernel.org>, John Stultz
 <jstultz@google.com>, Alexandre Belloni <alexandre.belloni@bootlin.com>,
 Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>,
 Conor Dooley <conor+dt@kernel.org>, Neil Armstrong
 <neil.armstrong@linaro.org>, Kevin Hilman <khilman@baylibre.com>
Cc: Stephen Boyd <sboyd@kernel.org>, Miroslav Lichvar <mlichvar@redhat.com>,
 Jerome Brunet <jbrunet@baylibre.com>, Martin Blumenstingl
 <martin.blumenstingl@googlemail.com>, linux-rtc@vger.kernel.org,
 devicetree@vger.kernel.org, linux-arm-kernel@lists.infradead.org,
 linux-amlogic@lists.infradead.org, linux-kernel@vger.kernel.org, Igor
 Velkov <iav@iav.lv>
Subject: Re: [PATCH v2 3/8] alarmtimer: Replace the freezer delta with per
 type expiry times
In-Reply-To: <20261116-b4-alarmtimer-rtc-priority-v2-3-b2c69721e489@iav.lv>
References: <20261116-b4-alarmtimer-rtc-priority-v2-0-b2c69721e489@iav.lv>
 <20261116-b4-alarmtimer-rtc-priority-v2-3-b2c69721e489@iav.lv>
Date: Sun, 06 Dec 2026 19:58:22 +0100
Message-ID: <87ld62kzht.ffs@fw13>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain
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
X-Spam-Status: No, score=-6.2 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Mon, Nov 16 2026 at 00:25, Igor Velkov via wrote:
> Unlike your sketch and what I wrote, this keeps the frozen expiry per
> type and compares it with the queue head in the suspend scan instead of
> queueing alarms: such an alarm would exist only to be read back, and if
> it fires in between, alarmtimer_fired() drops it and suspend proceeds
> without the wakeup. A version with alarms came out 44 lines longer.

Fair enough. But putting that array into rtc_wakeup makes no sense
then. freezer_expires can simply be put into the alarm_base and
protected with alarm_base::lock. That removes the extra lock and
simplifies suspend().

I've applied the first three patches and did the above modification so I
could adopt a unrelated patch series, which fiddles with the suspend()
function too.

I have a few comments on the rest.

Thanks,

        tglx

