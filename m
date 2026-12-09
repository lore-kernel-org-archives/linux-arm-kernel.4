Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0A78F606A31A
	for <linux-arm-kernel@archiver.kernel.org>; Wed,  9 Dec 2026 18:51:38 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=VAjMx6ak;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=R0nFi2U2
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Message-Id:Date:References:
	In-Reply-To:Cc:To:From:Subject:Content-Transfer-Encoding:Content-Type:
	MIME-Version:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=abSW23gmhrUPpMmNiyNNSpHDwcOwKsX/3KV4n7IGnBk=; b=VAjMx6aktvrfbR
	MKjK6WsNpooMpIDYPUfd9m+3Z+2Vs+bKVmowBE/MKB1KArrwuyu5m4b9GEeLiTvxXnCPkcfIIdWX/
	qlnDH3Uvt/qyonU3rH/sJBOayTUN2UNb35piolKpHUnOHIy/OVvVT+TghwwtIDPxFqqW/brZYbgcy
	Qfd9N0imKMvQSEoew8RiHnmKmnWz9n1i8oMt2ATwfmc45pcYxY3DmVygrPmt9Ynhrc5+Gu6BJUL/X
	P2/TNYyDTA+Qkf3otuLMOxvpqm8VRdVFLMs74KUgBe3XGTUfqtKgGvrCLghSdnbmNgA/Im5oy5jOr
	xdq33+0zm/+iwfdFqa0A==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbMlH-0000000D1UK-2bkW;
	Wed, 09 Dec 2026 18:51:31 +0000
Received: from sea.source.kernel.org ([2600:3c0a:e001:78e:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbMlF-0000000D1TM-24fI
	for linux-arm-kernel@lists.infradead.org;
	Wed, 09 Dec 2026 18:51:29 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 126BF43DF2;
	Wed,  9 Dec 2026 18:51:29 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 09D801F0092B;
	Wed,  9 Dec 2026 18:51:26 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796842289;
	bh=abSW23gmhrUPpMmNiyNNSpHDwcOwKsX/3KV4n7IGnBk=;
	h=Subject:From:To:Cc:In-Reply-To:References:Date;
	b=R0nFi2U2vkwiwTnoP28wbwKoXgkD/sDadchDxjep10HiecnCA8yqp+C/hA+UqGdPR
	 g0yMDEiNphpY2Z7OCfRoV6vCay/WU1gL4KvzVHtEyKHs3xZ9pfEf9O15Br7wrdoouE
	 13hdy1vkj5j+4cwEOJMFkonLkwceUpOSVpDwNFxFXGonaJnoSI8wS8793KIiwXzo1R
	 fAfZCh/7SzTiRYFEWIiJz4CbBU3V+9JXvplEQwttlfDrIf744k3W62ctdDktOPYasz
	 1KmlAjxxDWRIhKAfShrN0mMurP2iUTJP1+XN1t5ayuA1kBfkTKCRzH1z5kYEorBDP7
	 KLalgYxRcokWA==
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Subject: Re: [PATCH 5/6] clk: ux500: Separate the PRCMU DSI clock
 implementation
From: Brian Masney <masneyb@kernel.org>
To: Linus Walleij <linusw@kernel.org>
Cc: Ulf Hansson <ulfh@kernel.org>, Stephen Boyd <sboyd@kernel.org>, 
 Brian Masney <bmasney+clk@redhat.com>, 
 Jerome Brunet <jbrunet+clk@baylibre.com>, Lee Jones <lee@kernel.org>, 
 linux-clk@vger.kernel.org, linux-arm-kernel@lists.infradead.org, 
 mfd@lists.linux.dev, Brian Masney <masneyb@kernel.org>
In-Reply-To: <20261128-ux500-prcmu-clock-move-v1-5-77c49daad1d2@kernel.org>
References: <20261128-ux500-prcmu-clock-move-v1-0-77c49daad1d2@kernel.org>
 <20261128-ux500-prcmu-clock-move-v1-5-77c49daad1d2@kernel.org>
Date: Wed, 09 Dec 2026 13:51:08 -0500
Message-Id: <179684226809.342551.9882599081770675951.b4-review@b4>
X-Mailer: b4 0.17-dev-d2b70
X-Developer-Signature: v=1; a=openpgp-sha256; l=861; i=masneyb@kernel.org;
 s=20250903; h=from:subject:message-id;
 bh=M6WAbWFC+jyW3K/PTF9CHjTRP+wzih4GcsIqE15CfyU=;
 b=owGbwMvMwCW2/dJd9di6A+2Mp9WSGLIlFytHFNw7NelkivbzlDKeyfMdpokwPdi47pTagYXzX
 jQrWJZ/7ChlYRDjYpAVU2RZkmtUEJG6yvbeHU0WmDmsTCBDGLg4BWAi6+Yx/NO+7lBwPbrqt0KL
 ehcjN/+dbw0O4Yl+goaMsWuEp+9oF2D4Z6F38OnSpuln8i9cCklW23VPd31sQqOXt+GqhPURy8y
 3cgAA
X-Developer-Key: i=masneyb@kernel.org; a=openpgp;
 fpr=A46D32705865AA3DDEDC2904B7D2DD275D7EC087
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
X-Spam-Status: No, score=-19.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Linus,

> Keep DSI PLL lock, clamp, output and escape clock programming in a
> dedicated implementation. Share the PLL rate decoder and divider
> arithmetic with the other PRCMU clocks without changing their clock
> IDs, CCF operations or DT bindings.
> 
> Signed-off-by: Linus Walleij <linusw@kernel.org>
> ---
> diff --git a/drivers/clk/ux500/clk-prcmu-hw.h b/drivers/clk/ux500/clk-prcmu-hw.h
> index 52fe9eb39c09..dcd437e2730f 100644
> --- a/drivers/clk/ux500/clk-prcmu-hw.h
> +++ b/drivers/clk/ux500/clk-prcmu-hw.h
> @@ -4,9 +4,36 @@
>  
>  #include <linux/types.h>
>  
> +#define PRCM_PLL_FREQ_D_SHIFT	0
> +#define PRCM_PLL_FREQ_N_SHIFT	8
> +#define PRCM_PLL_FREQ_R_SHIFT	16

The corresponding mask is still defined in
drivers/clk/ux500/clk-prcmu-hw.c. Should these be together?

Brian

-- 
Brian Masney <masneyb@kernel.org>

