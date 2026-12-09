Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B9AB3606A31D
	for <linux-arm-kernel@archiver.kernel.org>; Wed,  9 Dec 2026 16:01:58 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=nL9f5bQm;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=qVq5TMbo
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=Kg0m/Ky0N0XvRyZ4YX5ydnu0/aSAd1jJfJUjU92G2Pc=; b=nL9f5bQmIvn18I
	6ML1uF2W+tKh5dErs4qT61cMTdrlKjFTQudUV62xSrHNtdlS7ts8I+RMhkgrWAYlP1K8KQPvXq3Wt
	M4EQGCC8OU/y0tahc1Kw3+oLSqhFz0vMBU16eWzdAtmddmzuaXsplqXkfqDz3i+fZIFmug+m8C/GB
	D3fO3UkoBKwYyDMsd9nmksjjQv/gVKN0XNkFOMby0DG05kxz0bFcdQrcz8X376+XS/7QXkp/zBJC6
	xzJbs0EKhjECaMaYK/PmfnmPKY6ZnUCjDjw7oAQ9bJSfZd4xm11v/m5sEBHxx5ypnCDjgN7O4a4M/
	jxMg7XVz0DLbZGZlflkA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbK70-0000000CZGd-2HA7;
	Wed, 09 Dec 2026 16:01:46 +0000
Received: from mail-dy1-x1336.google.com ([2607:f8b0:4864:20::1336])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbK6v-0000000CZCn-04kF
	for linux-arm-kernel@lists.infradead.org;
	Wed, 09 Dec 2026 16:01:45 +0000
Received: by mail-dy1-x1336.google.com with SMTP id 5a478bee46e88-38699cf08dfso1582346eec.1
        for <linux-arm-kernel@lists.infradead.org>; Wed, 09 Dec 2026 08:01:40 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796832100; x=1797436900; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Kg0m/Ky0N0XvRyZ4YX5ydnu0/aSAd1jJfJUjU92G2Pc=;
        b=qVq5TMboYBjWBhXkA0nuK78tjHsWyetjF3YlhQOgFivTpuO50dEg/FFQ1ZUUcYZdIq
         U3fiqDaCHYUUPENu6PEV2g34OZJat3LSoPOHFh4l6OJitFfOc3j+NOx/gH73LyAe/4AJ
         txNbDN+Dp9LN+etcdenSeFV3x7vj7zlbMoB0t1MzRpHRSw7Y3i60cSiqeMizSXXBgBle
         Bq2z3cl1zb2/RZ0xm3bsmYfFoKzA+w64/Fi7K2lQ21mLSmmKtyo5rIwBhs7zog5U6kYd
         NOJDLlcQTD19k7lziJ331n9YLAhvLt8l6D8FLvjZqLyl5nbSmV4TjZtwrhKMpeItAEfA
         pZ5g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796832100; x=1797436900;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=Kg0m/Ky0N0XvRyZ4YX5ydnu0/aSAd1jJfJUjU92G2Pc=;
        b=Sae1UqKByGh1k8amA9WJlpyMFdywFQUNuIHDTRit8mgscI8N8A9ibhKoedFvofoleu
         T99HOhxx0sZVnMwqP5Ui7YjD7rEdAfw8xfVStH+DGreHyIL8TOD0/HckuR5FTIyvz0/P
         jRZ23F3wEn6IOzE3t9f0jNplltE+LkcdPWvVAmbujz8aSnXvyQ99AnOM7KXSn9ZQcOQK
         OH6O0dBSLl6hTmGY27UouTIumGu70slUELK4Kje2JI0asvBKLFc+jjyJt6lZoFSelLDo
         /76UHW7dms/+O6Cww2HsBZYV83AT9MBaxaydhf81czlHvlLj1jdM0jnbqqr16dQlrGRn
         DTRA==
X-Forwarded-Encrypted: i=1; AL+hErGkfqL3K+GOBD0yhRdRx3BzO5kpUHHC5bAKSu1sDXb5NMlOHk8QRNy4rhSjymAmoh7Td++dTz2HL+0foRMr1D8g@lists.infradead.org
X-Gm-Message-State: AB4q+uFpSAm3OCMbAcReAjzDw0sqm9tr65pYKRUrtNoR7D2mANM3OzQM
	FlbyZwrifzPMnTmSZ/auXSGhxnynm5wqiFjNvUdA6y0agTwHFBndFueJ
X-Gm-Gg: AZFdTZepCxVySKpghX/FVvO1DjZoLdk7i1z064uCi4OoarocffraOV6hYGTM2AsKgGR
	lPHUUMFvRb5Cx06OYYiGMZAgpM+t5kpA4QjYZAmmMTQmHGdZBj7rDPTkt5NpjhZEc29NtJlzf9k
	hW9VkMWyGoGjg2/C5LNd3H+UgDfayg4QleOqH1SCDqDmoeP2V1t0pEmNNvBi+zkl2atROJUW99K
	NOQ4SdPD4JTsvbCSsvkv5ezWG7IXXBEYWszZeuwAmoQS9RD5+yxTGgM+D9+F79j7lzU26tLd06K
	teHgvkEYZdSyqhQz/p0g9FcK9EntI9EbiEUjMgXxNlaV8crCgSwfIY81b8697sqXyEx4aTiBNXt
	VTrr74MwST+qSdn+/DLWTussiDDdkfhUZnHNnF7X/QIGvChU7Oz8QKD76vruBXQcaldLuoIezs2
	QRPGkHKZj+opjUMuSK2IWPrGAGH9QBBEgBKJp9Zv7M19qAnqwd2oFqHqiDwx8u/SxBEexhQxkhi
	A0qMsLHoOONCfi1ijmra6bnsw1s8YrNK0DOMTWAjlBgcKscxwCkVDaBnJfgZv8E92upqDXbXt5O
	yP6pzuD4RvnnJ66+hIhDiVHN/a0zgGzNLe7GHuMd4GUFYCpqB3Odtw==
X-Received: by 2002:a05:7300:b905:b0:384:3123:a0cb with SMTP id 5a478bee46e88-389bc3af106mr4091136eec.27.1796832099366;
        Wed, 09 Dec 2026 08:01:39 -0800 (PST)
Received: from plex ([2406:6d00:a27c:4200::7be])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-389bef9b84bsm8797867eec.19.2026.12.09.08.01.32
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 08:01:38 -0800 (PST)
From: Chris Scott <gilroyscott1970@gmail.com>
To: netdev@vger.kernel.org
Cc: andrew+netdev@lunn.ch,
	davem@davemloft.net,
	edumazet@kernel.org,
	kuba@kernel.org,
	pabeni@redhat.com,
	robh@kernel.org,
	krzk+dt@kernel.org,
	conor+dt@kernel.org,
	lorenzo@kernel.org,
	matthias.bgg@gmail.com,
	angelogioacchino.delregno@collabora.com,
	devicetree@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-mediatek@lists.infradead.org,
	pawlik.dan@gmail.com,
	zhengping.zhang@airoha.com
Subject: Re: [PATCH net-next 1/3] dt-bindings: net: airoha: npu: add DMA pool memory region
Date: Thu, 10 Dec 2026 01:55:43 +1000
Message-ID: <20261209160128.2491709-1-gilroyscott1970@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <sashiko-outbox-256412@kernel.org>
References: <20261207120955.88611-1-gilroyscott1970@gmail.com> <20261207120955.88611-2-gilroyscott1970@gmail.com> <sashiko-outbox-256412@kernel.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261209_080141_059612_B686A285 
X-CRM114-Status: UNSURE (   6.76  )
X-CRM114-Notice: Please train this message.
X-Spam-Score: -1.9 (-)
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
X-Spam-Status: No, score=-6.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=no autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

> [Severity: Low]
> Should this schema require memory-region-names when memory-region has
> more than one entry?

Agreed. The driver only takes the firmware region by index; the WLAN
regions and the DMA pool are looked up by name, so a multi-region node
without names would validate but the pool would be silently skipped.

v2 adds:

  if:
    properties:
      memory-region:
        minItems: 2
        maxItems: 6
  then:
    required:
      - memory-region-names

maxItems is spelled out because dtschema otherwise fills in
maxItems = minItems and the condition only matches exactly two entries.
A firmware-only node without names stays valid. No in-tree DTS uses the
NPU node yet, and the example already carries the names.

