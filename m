Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 00431606A32D
	for <linux-arm-kernel@archiver.kernel.org>; Tue,  8 Dec 2026 02:43:55 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=YMlTVLNa;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Z2cisb9b
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Message-Id:Date:References:
	In-Reply-To:Cc:To:From:Subject:Content-Transfer-Encoding:Content-Type:
	MIME-Version:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=2xYgwrNtLcW/Kaw+84iF0rPDOxmaAxKmjTltL25mD8c=; b=YMlTVLNaLQbDJj
	zQQo6bHydtChFZJwkrO0UAh75tWOTepXGUvao9EF+JfbAgcVxoZ7XVFOWoDOg0o5F/4JHP8l1EBle
	wOr05etAoHqLGzcZ6UbWxlHHeatM5ppDIJe4SLA265xiTdKhvw6JqzS7It3V/KAC+E4BCBEkjkBKh
	Z36aTDFsJa6QKAwIxAikD0mwHo2ovHtI1sKmgwxUdnjOnAJuvC+7FSSoK6L1b2SptRg9EeXS90D/P
	71YdOlotARETga4VX70gi3JwpT/uX/soeq6J0rqzhlwe5gfBT61mCtIwAsZysa2PqLyQcsR2zD5eR
	PMnw7YIfSbqvcdskbUhQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xalBF-0000000801U-0J7g;
	Tue, 08 Dec 2026 02:43:49 +0000
Received: from tor.source.kernel.org ([2600:3c04:e001:324:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xalBB-00000007zzY-32oe;
	Tue, 08 Dec 2026 02:43:45 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id BF6AB623D4;
	Tue,  8 Dec 2026 02:43:44 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A9B8D1F00A11;
	Tue,  8 Dec 2026 02:43:42 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796697824;
	bh=2xYgwrNtLcW/Kaw+84iF0rPDOxmaAxKmjTltL25mD8c=;
	h=Subject:From:To:Cc:In-Reply-To:References:Date;
	b=Z2cisb9bifobkSd1UgeyJPkkK/mFZaqjOSiqhOBjHieyvF0Mn8NzqRD8E7zPwc6eE
	 K0cBoEufprFrlpgao8EQTMS0N7Xj/aAFvgexGfj3atOnB6uy7QTCv1OuHEgoEYdJ9r
	 TiWPjR6uKh3IR7PC0jdpZ3THXS6UqSZWHSqqGqsjWw5uh+KAYNXrZK3yT1j7kXVpyp
	 bUQqoa7fYVHFDqDVqSGGxZXKyFQJUfxnp3Kx/UceY9W9aPz/MZbvmndKf0oxDSCwXS
	 DU5Yhg7XFcpCKC2A94Q6zCukW2FZwiEJw2us67Lpy2GD9uF0YFa16aPOTd2OqXdHJx
	 WneI+WkBVi7EQ==
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Subject: Re: [PATCH v17 6/9] clk: realtek: Add support for MMC-tuned PLL
 clocks
From: Brian Masney <masneyb@kernel.org>
To: Yu-Chun Lin <eleanor.lin@realtek.com>
Cc: sboyd@kernel.org, bmasney+clk@redhat.com, jbrunet+clk@baylibre.com, 
 robh@kernel.org, krzk+dt@kernel.org, conor+dt@kernel.org, 
 cylee12@realtek.com, afaerber@suse.com, jyanchou@realtek.com, 
 linux-clk@vger.kernel.org, devicetree@vger.kernel.org, 
 linux-kernel@vger.kernel.org, linux-arm-kernel@lists.infradead.org, 
 linux-realtek-soc@lists.infradead.org, james.tai@realtek.com, 
 cy.huang@realtek.com, stanley_chang@realtek.com, 
 Brian Masney <masneyb@kernel.org>
In-Reply-To: <20261124023558.4088635-7-eleanor.lin@realtek.com>
References: <20261124023558.4088635-1-eleanor.lin@realtek.com>
 <20261124023558.4088635-7-eleanor.lin@realtek.com>
Date: Mon, 07 Dec 2026 21:43:28 -0500
Message-Id: <179669780803.76296.4172928887148208379.b4-review@b4>
X-Mailer: b4 0.17-dev-d2b70
X-Developer-Signature: v=1; a=openpgp-sha256; l=915; i=masneyb@kernel.org;
 s=20250903; h=from:subject:message-id;
 bh=uYNnLseQAYOwQTxlLE8641nPg5k0oiciLrODBl6kvlg=;
 b=owGbwMvMwCW2/dJd9di6A+2Mp9WSGLLF864wXXJ1O+FrZb2X7XF3vE+29N+r3FW/jbKO3jo3+
 fzbpWtlOkpZGMS4GGTFFFmW5BoVRKSusr13R5MFZg4rE8gQBi5OAZgIvyQjw++qrbxzrv8x3ff1
 bKLRiW08yzxusc7vP3U+bt6tjan3IvYx/A9dVbts9etP3JcPhk6022O5x3xSoKB3lbmR0y7nsqT
 Ht1gA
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
X-Spam-Status: No, score=-19.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Yu-Chun,

> Add clk_pll_mmc_ops for enable/disable, rate control, and status operations
> on MMC PLL clocks.
> 
> Also add clk_pll_mmc_phase_ops to support phase get/set operations.
> 
> Signed-off-by: Cheng-Yu Lee <cylee12@realtek.com>
> Co-developed-by: Jyan Chou <jyanchou@realtek.com>
> Signed-off-by: Jyan Chou <jyanchou@realtek.com>
> Co-developed-by: Yu-Chun Lin <eleanor.lin@realtek.com>
> Signed-off-by: Yu-Chun Lin <eleanor.lin@realtek.com>
> ---
> diff --git a/drivers/clk/realtek/freq_table.c b/drivers/clk/realtek/freq_table.c
> index 3446657a437b..bf3d46df20c8 100644
> --- a/drivers/clk/realtek/freq_table.c
> +++ b/drivers/clk/realtek/freq_table.c
> @@ -1,5 +1,6 @@
>  // SPDX-License-Identifier: GPL-2.0-only
>  
> +#include <linux/limits.h>
>  #include <linux/types.h>
>  #include "freq_table.h"

This can be dropped.

Brian

-- 
Brian Masney <masneyb@kernel.org>

