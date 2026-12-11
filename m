Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 64026606A692
	for <linux-arm-kernel@archiver.kernel.org>; Fri, 11 Dec 2026 13:27:43 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=b5gDzlbC;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=w2clW3Sx
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=G8oWgPOt9Eyp1Vh7b1P1YnsApn+b/n9iDsdJQRTuGpM=; b=b5gDzlbCulPT8y
	YcO4G8fTadJN7uUk9aRNB7i+IAWfiKkelNjto9O/ZrvzfP0eTFDF9zJikJyiBOyIz0leWHRuVkhvK
	Gnia+b9ItG5Zs7h7nk3Jwr8zZVqYu7c57R9c+eRKpYNQVWvkGkIFtXZ+yg81XY7p+GKBApjUj2dd5
	XImayhiBHri9UIYSbMaTe7nfeQslVc4FUrcnisH7mYM74HEM0aqLv6DmxQk0+J04VP6RuNse0YhNY
	pKWc/I9V1ZSSr2DKEtxd8PVzmm67KgbjneDgq9KbPMx8snHG4EiyXXZJ4R41g0tZzKVi2QQLo0XoE
	CuT62r3AfMRfssHI8pww==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xc0eu-00000000nij-2UPM;
	Fri, 11 Dec 2026 13:27:36 +0000
Received: from mail-pg1-x535.google.com ([2607:f8b0:4864:20::535])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xc0er-00000000ngq-3tFx
	for linux-arm-kernel@lists.infradead.org;
	Fri, 11 Dec 2026 13:27:35 +0000
Received: by mail-pg1-x535.google.com with SMTP id 41be03b00d2f7-cd60c5da24cso669135a12.0
        for <linux-arm-kernel@lists.infradead.org>; Fri, 11 Dec 2026 05:27:32 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796995652; x=1797600452; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=G8oWgPOt9Eyp1Vh7b1P1YnsApn+b/n9iDsdJQRTuGpM=;
        b=w2clW3Sxw6ctNuV/mH962XRDx8Vf2rmlHnZU/+kkmEDTpwKbCeit6bASH5Gk5W+OIL
         4M3qsZuymDSUVTlkCIKRQEUjC5/uj2LRqofr0hu089aGmCmTk13JjgF7+/pStn9W4EdJ
         MeTRlPjUetRxyGhp4iNCwjyrbvcCjFc4lFY7Bnsjo6Rr4BwVQeUao/CjEBIQjl8vmwMu
         ZKPNe1L10HY7x7gHYiDM8F+cx5tKjGh5MVmtNYFz00X2JkkeSC7UxFyGJFwtT07HIQJE
         xwpx5FKXun7bM7g3v0j/kTWoj238TtuM+nhKFodeMLK9vmf5OVrxOUpfsfkb1IpoTUt4
         BqFg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796995652; x=1797600452;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=G8oWgPOt9Eyp1Vh7b1P1YnsApn+b/n9iDsdJQRTuGpM=;
        b=ob1F3IP9DeY4Rysc+ZffXunh7Mhs31oib+A2PooDXoaOnTl7k3oSt69tKgqiJPKmL7
         bo/fkCqzMk2VrmFTGGPmpf83WdrJiqM8qO/qwg2d5fcjZoui0D5mEfpuE4/1n9DJLkAX
         4ChkH+KwV5wERBW6IPrsAykM9djFJa4V8YGEeujemoASkYQsfLw6Os3K2/mKcvRT9pEh
         a3isr39RSzgfWeFXIuzJ9vEYOM0/3+KmxXNzV0hZ/mSgt7A9tJvbTNjjD/0rQJ0VWK3f
         5u5EyI9gBlrj/d9yfpkPc32ndayFonw5V7bghdETw7comV7K632YxrrMo6RaygSGUdBU
         RqHw==
X-Forwarded-Encrypted: i=1; AL+hErHokdH/YgObsTfDiIkMHY6fq/2lMd9Fk61To/L2PrbTJNHlbGRiBM9fP4XNHrzAJ9FrGA9jqA0gh8SI9SxbgpKS@lists.infradead.org
X-Gm-Message-State: AB4q+uEzeEwgQPyGXdLoiDZmxdoejyQlalRTLtrldVbxjCxmPyo07qD+
	GREnYqFiFr9i/+zviKdM/KKNYvZxWM+oASDzJnU/VEwRcTzRJtdG3IEN
X-Gm-Gg: AZFdTZcQMlWj9NQI1G/gr38nqEk56cydJzy71eE1E4/GbbSa8m4TUF7C5I3ku3+lCAr
	/RUW0Ltago6bbKVvIGRg+7Ua5cI8BRZ9PhjZthf4erp42EcJDftWJUF+Ivk5jJ0lzfDgIxHDo0c
	iJqRIqjQauO1C2ljf61nUmhokwnv95WLSCe3h7yPfGiExVdmZxxxu7MQYNcpWrmXDxXjN8p0/1h
	J3xNCO7brKeJhP88AXhuLXjBTk0Gd9J7J0GwwCARkVPPUIGX0A03U1kRQHLP2Vcxjanxri/0yDp
	WoPv8gfF5+wXMmUSTLL4Y9K5ZEiwg5sZFqePIktxdFshrFdVVA1Bo/EmAW/Uf3WIb4+nQcpBQRp
	f3uFEAWsfrCiYIKz/tDekKN73t53fBIMJe5w/nlIqj/f08pSby0TEHH2Njd863dMvSAxrA/MS28
	v6fTut5KJs7EYRvvGPyOmhzqnrZbJJ0EXl3GjqCy7a2sN//BpDjaHubuKbTBAnWrcnmBGe3qkZk
	y/ILEYHjD/XZU7i1MVzsHwO76zqkT4Jouuo4ZXvsPCzBCBI/tnElvAbD7avtDmtGfyRyKFXXJ20
	fUJySehRLPdTpf4xgZQtU/+M+y8SMo/4ywwP4+C1nwkLcc+1Gue9OfKibWDro2ApRifCVbkIwjS
	0D1bp6vgqPcsm/pFu4zqzI2lA3lBL
X-Received: by 2002:a17:90b:1847:b0:3b3:9ce9:f747 with SMTP id 98e67ed59e1d1-3b8ba6dafb6mr2099208a91.19.1796995652275;
        Fri, 11 Dec 2026 05:27:32 -0800 (PST)
Received: from localhost.localdomain ([2405:201:301c:f8cd:2945:4431:52dc:4728])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b8bededf1fsm3921910a91.1.2026.12.11.05.27.26
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Fri, 11 Dec 2026 05:27:31 -0800 (PST)
From: Aryan Sinha <sinha.aryan03@gmail.com>
To: Louis-Alexis Eyraud <louisalexis.eyraud@collabora.com>
Cc: AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>,
	Matthias Brugger <matthias.bgg@gmail.com>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Chen-Yu Tsai <wenst@chromium.org>,
	Tzung-Bi Shih <tzungbi@kernel.org>,
	Benson Leung <bleung@chromium.org>,
	devicetree@vger.kernel.org,
	linux-mediatek@lists.infradead.org,
	linux-arm-kernel@lists.infradead.org,
	chrome-platform@lists.linux.dev,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH 0/6] arm64: dts: mediatek: Add MT8189 Skywalker based Tarkin Chromebook
Date: Fri, 11 Dec 2026 18:57:13 +0530
Message-ID: <20261211132721.18564-1-sinha.aryan03@gmail.com>
X-Mailer: git-send-email 2.46.0
In-Reply-To: <8575a24ab8b06dcbea69d0920c476eb28b0b4898.camel@collabora.com>
References: <8575a24ab8b06dcbea69d0920c476eb28b0b4898.camel@collabora.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261211_052733_998053_CCEB7DC6 
X-CRM114-Status: GOOD (  13.27  )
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

Hello Mr. Eyraud,

On Fri, 2026-12-11 at 13:56 +0100, Louis-Alexis Eyraud wrote:
> But since you've sent yours first, I took into account in v4 [1], that
> I've sent finally today, some of your mt8189.dtsi changes, so it would
> also simplify your series on top on my series and only have to deal
> with adding your board devicetree.

Thanks a lot, that makes it much simpler.
 I will now rebase my change on your v4 and drop the SPI and watchdog label patches from my series, so the v2 will only
have the Tarkin binding, the board dts and the hw prober changes.

> Out of curiosity, what is missing for PCIe so you've could not enabled
> it on your board?

I left it out because, I saw the whole SoC freeze when the PCIe controller was
built in and probed at boot, with both T-PHY v2 and v3. Later, when the controller was built as a
module and it loaded after boot, it worked fine and the Wi-Fi came up.
So it may not be a real problem, tarkin has a MT7925 on PCIe, So I will try it
on top of your v4 and report back, same for USB with your usb series. Thanks!

Thanks again,
Aryan

