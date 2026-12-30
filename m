Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E3B18606A31F
	for <linux-arm-kernel@archiver.kernel.org>; Wed, 30 Dec 2026 02:13:59 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=mNzOBy7g;
	dkim=pass (2048-bit key) header.d=lucidmail.xyz header.i=@lucidmail.xyz header.a=rsa-sha256 header.s=dkim header.b=CxhP1pAF
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=UVHDRUV0f8JdcMmOfUHAqjW0OuCwchZr9F8XJ9z4Clo=; b=mNzOBy7g8pws+x
	4WQvGvWC6mmAW6ZOuMDv69inf8pazozm2OMOH6IUhQaWxj+lwOox0TdnTeQuiExhFbineJDaGzF2l
	9DQWpirM+99Q5dtdgHvgzR6oJglMRoym2LYsHEQD3A5YzVAbF8RQ6iZVeTt+7HVGN/rLAoWHaUWQu
	PBTAPs79lS2fVuEUu/O6RBzam6PQUE8W4x5igieCfLyGwUmF+99mQYX8dgPiKePcEExMruOyCike+
	FJ/14Kt2wWppMYpJAJvidhQDT1RJ8OkEYqyhd/xvlukZdhGFA+pRPdsL+PQ4yAiMJqW8FWOnmdef/
	NvPxuWVO+dHsbLmqBk0Q==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xijCM-00000004vSy-0Ahc;
	Wed, 30 Dec 2026 02:13:54 +0000
Received: from mail.lucidmail.xyz ([2a01:4f8:1c1a:5a04::1])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xijCE-00000004vQR-2YZt
	for linux-arm-kernel@lists.infradead.org;
	Wed, 30 Dec 2026 02:13:47 +0000
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon) with ESMTPSA id BD629179D4D;
	Wed, 30 Dec 2026 03:13:42 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=lucidmail.xyz;
	s=dkim; t=1798596824; h=from:subject:date:message-id:to:cc:mime-version:
	 content-transfer-encoding:in-reply-to:references;
	bh=UVHDRUV0f8JdcMmOfUHAqjW0OuCwchZr9F8XJ9z4Clo=;
	b=CxhP1pAFxD8JwWpqDaKJByxd3ABqTrJdB3FPorSSkCz/xjcdYwyydyCc5HgUkxzwxjOv9f
	7EdbTZNlGMB1dbF0uS+MgYZk8+WNCA51wxh1GLZg3QsabSpqkV4cszl282bXPtF4afunFt
	yDXpZNVniRhQTehZmYH4vFyN2h3EbZrftdWNs52kbCAdZ50plAcRjsf9q6F3AH8yxzUyOE
	LC5bP5OBQnBxxIgpdIXATeVwnLZtwehj7o2Tj0DDuK3TjM4uIajVSsT5TXS7fLLC7fLMUD
	J3HLrjPpEFMAQ5t8rA0+8+vyynII+lXeOAR+mwOTB4dilL8PvfrXBpqiW136NQ==
From: Leonard Widler <leow149@lucidmail.xyz>
To: Chen-Yu Tsai <wens@kernel.org>,
	Jernej Skrabec <jernej.skrabec@gmail.com>
Cc: sashiko-bot@kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-sunxi@lists.linux.dev,
	linux-kernel@vger.kernel.org,
	Samuel Holland <samuel@sholland.org>,
	Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
	Maxime Ripard <mripard@kernel.org>,
	Thomas Zimmermann <tzimmermann@suse.de>,
	David Airlie <airlied@gmail.com>,
	Simona Vetter <simona@ffwll.ch>,
	dri-devel@lists.freedesktop.org
Subject: Re: [PATCH] drm/sun4i: dsi: Handle long responses to DCS reads
Date: Wed, 30 Dec 2026 03:13:42 +0100
Message-ID: <20261230021342.2115302-1-leow149@lucidmail.xyz>
X-Mailer: git-send-email 2.98.0
In-Reply-To: <sashiko-outbox-292226@kernel.org>
References: <20261230011043.2073398-1-leow149@lucidmail.xyz> <sashiko-outbox-292226@kernel.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Last-TLS-Session-Version: TLSv1.3
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261229_181346_836688_DDA78C97 
X-CRM114-Status: UNSURE (   6.53  )
X-CRM114-Notice: Please train this message.
X-Spam-Score: -1.6 (-)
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
X-Spam-Status: No, score=-8.5 required=3.0 tests=BAYES_00,BULK_RE_SUSP_NTLD,
	DKIMWL_WL_HIGH,DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	FROM_SUSPICIOUS_NTLD,HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS,T_PDS_OTHER_BAD_TLD,USER_AGENT_GIT
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Wed, 30 Dec 2026, sashiko-bot@kernel.org wrote:
> - [Medium] drm/sun4i: unverified RX_FLAG check in sun6i_dsi_dcs_read()
>   risks regression
> - [Low] drm/sun4i: dead multi-byte loops and CRC bound in
>   sun6i_dsi_dcs_read()
> - [Low] drm/sun4i: missing 0x3f Data Type mask in sun6i_dsi_dcs_read()

All three are valid. In v2, I'll drop the RX flag check, since I can't
test the A31 or the A64. I'll also copy only one byte and mask out the
virtual channel.

I'll wait for other comments before sending it.

Leonard

