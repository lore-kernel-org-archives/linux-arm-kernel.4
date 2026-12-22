Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8CE93606A333
	for <linux-arm-kernel@archiver.kernel.org>; Tue, 22 Dec 2026 15:37:35 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=gcsK+hYc;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=UO9rJGsl
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:Message-ID:Date:Subject:Cc:To:From:Reply-To:Content-Type:
	Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
	Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=Rf83CKuPBpVtSTjkgr/ye9hGpVoOEJjeEUj2itkioTU=; b=gcsK+hYc3U3YTbUrA87tQtkExw
	4BlxY7WXxu1IjH4jBY9mIudVeQML4sbnSwLfSDXaG7bIHNc/xCSgdb2dFEYvCe9l/JU8LGg23mE6c
	2Uoq6TQzqeny/J6kgAQLoXZtYS8aCpfCAyZqvkV0YTr0ucz7WZdd1NT7Si3p60ar4CBkQnjyqqhHx
	GsiFFMmqe/PwGmv15Mx0xBwAJpRvwc7eph8/lOwKvEtv6u3hcv35GgJhoCzi6t/qDCK1ZGtiq33x3
	jDF15pnIPh1oJ0QAZy0zippp9UhAkANnyhtoPHQBwPVNqG8FajmikZW0TRI0F8iLqPITHmIRtyfyf
	j3Af0JAA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xg1vb-0000000Awyp-47F5;
	Tue, 22 Dec 2026 15:37:27 +0000
Received: from mail-wm1-x329.google.com ([2a00:1450:4864:20::329])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xg1vZ-0000000Awx5-29YI
	for linux-arm-kernel@lists.infradead.org;
	Tue, 22 Dec 2026 15:37:27 +0000
Received: by mail-wm1-x329.google.com with SMTP id 5b1f17b1804b1-4a2000d5fb1so5324795e9.1
        for <linux-arm-kernel@lists.infradead.org>; Tue, 22 Dec 2026 07:37:24 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797953843; x=1798558643; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=Rf83CKuPBpVtSTjkgr/ye9hGpVoOEJjeEUj2itkioTU=;
        b=UO9rJGsltJaQp88ednp1UPAAS7C29/9m0atsFTVuHcnemVPFsMxxdpvImFot8Pu8wD
         KGiHfN6/o+idSYc31ZdsMWepBZKEWzwcba4h9A2rqdd/0QYPaP95VCpPLls7ZHZdIzgW
         Cdtcc+wgGVSFtZE9GpD5Jnqs1tEnnTIYT6aKpqq/BFllvAiI+kPRscpg7T3SkLtx05GV
         KtaZDnenh2xOXEm0a459umZSeri6Z1JauzoMuzaCTDLDcvbqL3pPmS0MS/40jza194T/
         18xaw5xzeKkYieYQtqp/C2SBgSzkEJ0i6J7tnuNpUoHIDSAUqutu83aoPC7Sz01mVvti
         zcFw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797953843; x=1798558643;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Rf83CKuPBpVtSTjkgr/ye9hGpVoOEJjeEUj2itkioTU=;
        b=WapMOBUKi4sjb6OTIxrE4bdImfkF9GLAosgcfm7qR1zPisJVMmwedOQwnlGF0By5BE
         LZG3yY0zsF3SNNmCGkQzIGGo2j4CUWIPn5mJDLf3BkY5qOTkMsVIqOLBb92ROWsIsfoi
         EK68vaxSB5Zo99ry0G0KJsXebV66e6zO5Wy5QxBrqZtj8ZZcQjWmEu9guEeO+g3l7gzp
         ob6wxTFaP4zpkBweLV1EAkLe40UXfKWr5Ibaw/xyxGje8lM0AgmcJ9rhbhEFCG9H7RpD
         euiHQMNDtPSuRdZE2IVMmuvofsDn8WcJuVYdSnOfPQ2/MM3meElonroyAUSlOpDup7N/
         4sBg==
X-Forwarded-Encrypted: i=1; AL+hErGB3lqo5meR9G93LFlN4DMEF5mXAbCMZ2gb/nwU5P/uXAkXlXarUEwbeEtUiv7T025hBT76CjJBhIGgV/JU+xi5@lists.infradead.org
X-Gm-Message-State: AB4q+uGf0lk+ajQZRjD3SXqOyySvGxtIzoHeMo4ccH1X4T78eQtuFUer
	KGiA3OGQ4uUOLXI8V/pQi0QWqm9p+DifKs/burBD1BCWUZ4hLxvUUuor
X-Gm-Gg: AZFdTZc45UNZoxZqBBBos617ODbTrtQEGqo9eUIOL2zna7QxEjs1uNs/1ff7iAb16zn
	RyE7qz/kShhn7jORdEA2PltMBoR3r+xhRoRWnkkgJ8BMXAiCu3+D5jfcm0YSEQwpNOiQAY5wFi1
	be91Lbod2upNgwQ2ETe0Qgo1HKOyg9Z5eCo+WSqRyUuGO3INtl/wACm/sKZiVYiGrrhNEMEbb73
	3V47d+o2Z0/9EI1a3cNAu5OYwP1NJ0jy+YGH7uORSdu74Alze/LIq9nCC+Q8i616z+BqrCprLQ/
	3LFJzeNQHkjzRmL+bKwSv7kckdmms6xY0XKwImX+UyDeEMirv3C51VvKADUu6LjaaiM1Ql9iAqT
	CU/XojVafMbzzxzV6kMyNuD7jhyAWUQexx+aC6K8f//F95quzEe4Z3XHkRCUBmAJ/VX7ZtzpuwJ
	roQRbeqJMk5VRqxpHW1JXu/h98dLoZfjlNLoXbwcoNNRYZS9+bogjm9SHAcSGr0GSdu+zlSMpWU
	UVgg/ZURgGowPEUDzd2kJAZDJgb5Y1pPrdFfMJfA8nlk4+RrCO1b9VUl4MiulZ4EisqEbLvndAJ
	nX58GKBMiGvY2mDVeGyXGe+stW3hPkLNmucE4N19uEbdFBuQrQtVUU0gdpziUMFSk37tWCacUdK
	ZZiDyJcefg8vjoahCy9zFVYxIYMtjzedK3QjOydxH4/qfJ92M5haRJivHBSNAd3pF3g==
X-Received: by 2002:a05:600c:4e08:b0:4bc:36a1:e30e with SMTP id 5b1f17b1804b1-4bdcf8bffbfmr44738985e9.31.1797953842965;
        Tue, 22 Dec 2026 07:37:22 -0800 (PST)
Received: from Ansuel-XPS24.localdomain (ip157-104-231-195.pool-bba.aruba.it. [195.231.104.157])
        by smtp.googlemail.com with ESMTPSA id 5b1f17b1804b1-4bdb5598671sm251430705e9.9.2026.12.22.07.37.21
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 07:37:22 -0800 (PST)
From: Christian Marangi <ansuelsmth@gmail.com>
To: Andrew Lunn <andrew+netdev@lunn.ch>,
	"David S. Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Lorenzo Bianconi <lorenzo@kernel.org>,
	netdev@vger.kernel.org,
	devicetree@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-mediatek@lists.infradead.org
Cc: Christian Marangi <ansuelsmth@gmail.com>
Subject: [PATCH net-next v3 0/2] net: airoha: npu: add OPP table
Date: Tue, 22 Dec 2026 16:37:07 +0100
Message-ID: <20261222153711.369425-1-ansuelsmth@gmail.com>
X-Mailer: git-send-email 2.55.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261222_073725_567847_6CF0DF8A 
X-CRM114-Status: UNSURE (   8.75  )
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
X-Spam-Status: No, score=-11.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT
	autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

The NPU can scale to different operating state from idle to normal to
turbo. Attach a passive devfreq that will scale the NPU frequency with the
CPU with the use of OPP table and opp-required properties.

Changes v3:
- Add dependency for clock and operating-point
- Address problem from sashiko
- Better handle probe order
- Make devfreq optional to support old implementation

Changes v2:
- Out of RFC
- Add documentation patch
- Make clk optional
- Drop redundant dev_set_priv

Christian Marangi (2):
  dt-bindings: net: airoha: npu: add clock and OPP property
  net: airoha: npu: attach passive devfreq scaling

 .../bindings/net/airoha,en7581-npu.yaml       |  30 +++++
 drivers/net/ethernet/airoha/airoha_npu.c      | 116 ++++++++++++++++++
 2 files changed, 146 insertions(+)

-- 
2.55.0


