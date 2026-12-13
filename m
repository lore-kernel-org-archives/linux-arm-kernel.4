Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B953F606A31D
	for <linux-arm-kernel@archiver.kernel.org>; Sun, 13 Dec 2026 20:57:25 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=p/cnmm0D;
	dkim=pass (2048-bit key) header.d=teslabs-com.20260707.gappssmtp.com header.i=@teslabs-com.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=sxL0oqCL
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=6IBW+wcNUqBJ5CdaVX0b0gDvQxu7Z41efMVmjSQiJIA=; b=p/cnmm0DowXQ9v
	vDYTslYuoQSZAXdPCDDjto/X5CGnhHL93lGJYcDIjfQuKoTvUb85VQ3fs0key6i83uGJhIyigLbWa
	ffkQzsvumEx3nTb6DK7miZPsP55ErLwC61ymOFZrns9yFScftIRynwULhE3d8BJoOEyKTV3auS7Pr
	g3JS375671pUygXts0H8FNvDxtTRWBotQTNda5qo7f3Zh6u2GpL6UMzWpxp1ucBT+t7D+2vQrnYMf
	t5KT3Xk3xYis3CV4Xe17MJ85Regm5aZ1CyodCDFDklLsT7cLGbsy5k9XLYs6agjH39g9L5hWjn/UX
	LxggvGzWK1AJc/FFb3+Q==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xcqdD-00000005jhh-1I2O;
	Sun, 13 Dec 2026 20:57:19 +0000
Received: from mail-wm1-x32e.google.com ([2a00:1450:4864:20::32e])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xcqdB-00000005jhL-0Xl0
	for linux-arm-kernel@lists.infradead.org;
	Sun, 13 Dec 2026 20:57:18 +0000
Received: by mail-wm1-x32e.google.com with SMTP id 5b1f17b1804b1-4ba013938d7so26666575e9.2
        for <linux-arm-kernel@lists.infradead.org>; Sun, 13 Dec 2026 12:57:16 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=teslabs-com.20260707.gappssmtp.com; s=20260707; t=1797195435; x=1797800235; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=6IBW+wcNUqBJ5CdaVX0b0gDvQxu7Z41efMVmjSQiJIA=;
        b=sxL0oqCL5oqm6+st+QLlU+7XH3GMAS2AemlgOaUON2k3BBzjKhHNRbF49LwhmLAroP
         NEWZlbk7kYl14y3qF6RBT3IOQCeNakLrkHmGdcxePbBET0cNK840ZCeseCNep2BNmfDe
         /YSfDoehir7Hh127koeM74ZoimrbifCY6qDFlZRq8mtkabrytIbtdJ8w2ZhAA8FOg95T
         W5u/IW8e9eZ6b4N4MNV3Vq2Juh56XJauQD2IhPlYUdyPJQgD4lhfoK/OMpRXXcujAWxi
         w5fmtyu5L5OfnSkSdVctmRW62l4MjrpSFs+I+rona9wHiN9i85FmqfKe/DBUHP7a+sld
         /mHw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797195435; x=1797800235;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=6IBW+wcNUqBJ5CdaVX0b0gDvQxu7Z41efMVmjSQiJIA=;
        b=X+0HSoY9QQtR52V8kK8Utjs4gMuk0oVky53KXSGuPoWPjROLMRmd8HbxIokEJYYLM5
         hzSlgOZEGMskh4EC/OVpogOxNLDr0xOUnpTmm57yZhwQKc2lHn5I6pV8KAYoMmtH5WmU
         OedB/pRQtJqPPQrMluxNGuTfZEpGYiRGmHzSPpwZ1VTk1139FlE5E9Rfq3a0Ru5k742i
         OiK8SfyiOkEOXkL/seFfHcwqpR/2yLMs7Cq1xy+U30PRwf+7YruQxco7S0gf3o317ZNa
         hhaR4+KtSWAEHk3z8jYIZULsIqDfEXwvnaLhYWUj3S3qmUTrneohljZ2Bq8GLVtiWFNQ
         EZng==
X-Forwarded-Encrypted: i=1; AL+hErEWODF1PQ+i/raWGwvSxxeS5kOYkJqVi6Anm44XX6NyETBVwe0p3tCd6ZJ5712JLVpXUXqEEz8fUR7tRNRBenLJ@lists.infradead.org
X-Gm-Message-State: APuU4Z+CGenARyTrvVNKrHX8f1hSLLNKiDCHxs2l7WCtTTi/9EM0Hym6
	2xKulv0GiyMgQrTVoZIjI7IsHlfrfKj13ODk5+PtVH50iTdI84iqMrpqx1Q8eTF5Bf98z07daCr
	XiFoToRL4IQ==
X-Gm-Gg: AZFdTZduikL5kYRrM1gBzAVRvbWPisW9UcjT0Kf5HJ0uktj6yxDDHuX7dTfymS5F/8x
	SleJ6YbLP9zQ5dwxC2pzyAE8ltJ4k+IoFFBGObKzWa/+zDImpz1vvXYEuA73bqRBIe1Uglq7LHb
	OcrBkt92L2mz1kPfDsqbO5gotd8EwvxfIO1gq1R2ZtvUjV24/WIZc6cFmhTIUdbpMF4ZG+rmGOF
	n/F1WEhgQkgKB+yA7FaKtODIGRHdIiYgAhBFQbey046nBRD19d9sRjboiEaj5OVMFveinUPSSRe
	a6t3iduCa3TbMasMxMpE/QiHknfan14krtGzpHW/hv49Im2mYASFYkT9wyAlTxD9oT91FalpfXu
	yzP5GNwgx6NhUKr4IWm3AQIyD+jBXZoIBgwWXfon39KRqCxnMsAxet744PGklZyfg1chc7eV2PM
	4NI9wgKX+ttg6YpDJrkzuO33nl8VsI7meWZu6wiMaLj82cG0FyZ13ddNtmMwJ6Vr/WFo3fNv1DG
	tKfqmZGsUa9o01CZtaCzfFfkGPV5GEdvSVblISaeIt7Kae82MYDNP5674TITs9JphZYrv1IgDNr
	UPysLobxCtt9vZKU6Tls+BfK67p6K9kxvH0j/YSvuR4AJkbwU3JcLAUGFE5cVSzeoqBE2SbAS7E
	w30mqIFljX30=
X-Received: by 2002:a05:600c:b8d:b0:4a1:6992:f861 with SMTP id 5b1f17b1804b1-4bc368171bdmr84697125e9.1.1797195435186;
        Sun, 13 Dec 2026 12:57:15 -0800 (PST)
Received: from localhost.localdomain ([139.47.121.129])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bd7f355eeesm55901735e9.2.2026.12.13.12.57.14
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Sun, 13 Dec 2026 12:57:14 -0800 (PST)
From: Gerard Marull-Paretas <gerard@teslabs.com>
To: Arnaud POULIQUEN <arnaud.pouliquen@foss.st.com>
Cc: robh@kernel.org,
	krzk+dt@kernel.org,
	conor+dt@kernel.org,
	andersson@kernel.org,
	jassisinghbrar@gmail.com,
	fabien.dessenne@foss.st.com,
	baolin.wang@linux.alibaba.com,
	mcoquelin.stm32@gmail.com,
	alexandre.torgue@foss.st.com,
	devicetree@vger.kernel.org,
	linux-remoteproc@vger.kernel.org,
	linux-stm32@st-md-mailman.stormreply.com,
	linux-arm-kernel@lists.infradead.org
Subject: Re: [PATCH] dt-bindings: hwlock: st,stm32-hwspinlock: add mailbox cells and interrupt
Date: Sun, 13 Dec 2026 21:57:13 +0100
Message-ID: <20261213205713.3260-1-gerard@teslabs.com>
X-Mailer: git-send-email 2.45.2
In-Reply-To: <366d3049-248d-4f3c-bcfd-ca66cf8a69d2@foss.st.com>
References: <20261125135231.98914-1-gerard@teslabs.com> <179666299634.1007109.8835763286712470402.robh@kernel.org> <366d3049-248d-4f3c-bcfd-ca66cf8a69d2@foss.st.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261213_125717_206540_CB43C8F1 
X-CRM114-Status: GOOD (  12.83  )
X-Spam-Score: -1.1 (-)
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
X-Spam-Status: No, score=-7.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=no
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Arnaud,

On Tue, Dec 08, 2026 at 05:59:48PM +0100, Arnaud POULIQUEN wrote:
> This binding seems to be for Zephyr, which uses the HSEM peripheral as
> a mailbox on the STM32H7 series.

It is for PebbleOS, as said in the commit message. Its STM32H747 port
runs on both cores and uses the semaphores as doorbells between them.

> The HSEM Linux driver defined in drivers/hwspinlock/stm32_hwspinlock.c
> does not implement the mailbox support.
>
> In consequence, do these mailbox bindings make sense here?

Right, no Linux driver uses them today. The binding describes the
hardware, though, and the doorbell is a function of the HSEM block
itself: releasing a semaphore raises the interrupt of each core that
enabled it, whatever OS runs there. The interrupt line is not described
at all today, even though each core has one.

These are the only additions needed to describe it, and they don't
change anything for the existing hwspinlock users.

Regards,
Gerard

