Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 36B68606A31F
	for <linux-arm-kernel@archiver.kernel.org>; Mon, 28 Dec 2026 06:08:06 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=UYBlMr8H;
	dkim=pass (1024-bit key) header.d=xiaopeng.com header.i=@xiaopeng.com header.a=rsa-sha256 header.s=default header.b=L2SDZFog
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:
	To:From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=RrpykDiDyVqB5eagUVUEbRh73z0sLFEQ+THEb0GCsfg=; b=UYBlMr8HfPwBOx
	ETJvdq5I561wJ6r2gG7j6zUzrAxlFeRHHVrBLvL+uKNonEyiu4SRsJ+Zh61zel0ECkrXTFSWElU+b
	ZLuUWjPgThcTICm03rAMWLWb0DXTUZLDA6GTK1pOnwWGAgIzaAo7BFu5DuYdCywh8+CP3C/b9xbm1
	0ebx49bmmzfoSERPgTXRAyBdAKITyZ+Wlb70pYTocyphD+INsI9/cx+VLIi5MN5ioEFP7SIZDZg98
	aqR2+T8SKSWKkiJC18P2FSeEwTQrVM/x/pM44qQDYteHHpoBbdv6PS1ppPYh/gFRcDlEoss2nszoh
	VTXEw6IUH1Hufa/TSKjw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xi3tm-00000001fuM-39gi;
	Mon, 28 Dec 2026 06:07:58 +0000
Received: from out28-125.mail.aliyun.com ([115.124.28.125])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xi3tj-00000001ftH-23hK
	for linux-arm-kernel@lists.infradead.org;
	Mon, 28 Dec 2026 06:07:57 +0000
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=xiaopeng.com; s=default;
	t=1798438066; h=From:To:Subject:Date:Message-ID:MIME-Version:Content-Type;
	bh=RrpykDiDyVqB5eagUVUEbRh73z0sLFEQ+THEb0GCsfg=;
	b=L2SDZFogNIGy6T362OK6Ux2tHLrMyHCuiRKuHWOta47qpltY4/aFMl1hpzu5MLxe/zCtbejEtQ1j+DTxrS2UJyW5yMlw0FcUQZoT7k9vBwTbOSMwFcStPNgUNVrycCUsrGRH3Fh+FplHIj+l7uPNhL5WA46GtgVsSN1QSKSKI2Y=
X-Alimail-AntiSpam: AC=CONTINUE;BC=0.3346836|-1;CH=green;DM=|CONTINUE|false|;DS=CONTINUE|ham_system_inform|0.653209-0.0270444-0.319746;FP=2684056946711695303|0|0|0|0|-1|-1|-1;HT=maildocker-contentspam033037033194;MF=liuwb@xiaopeng.com;NM=1;PH=DS;RN=11;RT=11;SR=0;TI=SMTPD_---.kXQKHbb_1798438065;
Received: from localhost(mailfrom:liuwb@xiaopeng.com fp:SMTPD_---.kXQKHbb_1798438065 cluster:ay29)
          by smtp.aliyun-inc.com;
          Mon, 28 Dec 2026 14:07:46 +0800
From: Liu Weibin <liuwb@xiaopeng.com>
To: Andi Shyti <andi.shyti@kernel.org>
Cc: Pierre-Yves MORDRET <pierre-yves.mordret@foss.st.com>,
	Alain Volmat <alain.volmat@foss.st.com>,
	Maxime Coquelin <mcoquelin.stm32@gmail.com>,
	Alexandre Torgue <alexandre.torgue@foss.st.com>,
	Wolfram Sang <wsa@kernel.org>,
	M'boumba Cedric Madianga <cedric.madianga@gmail.com>,
	linux-i2c@vger.kernel.org,
	linux-stm32@st-md-mailman.stormreply.com,
	linux-arm-kernel@lists.infradead.org,
	stable@vger.kernel.org
Subject: Re: [PATCH] i2c: stm32f7: reject an oversized SMBus block length
Date: Mon, 28 Dec 2026 14:07:44 +0800
Message-ID: <20261228060744.4082326-1-liuwb@xiaopeng.com>
X-Mailer: git-send-email 2.50.1
In-Reply-To: <ay44U1ZSexVTcJQ6@zenone.zhora.eu>
References: <20261222084021.896686-1-liuwb@xiaopeng.com> <ay44U1ZSexVTcJQ6@zenone.zhora.eu>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261227_220756_105376_ECC67BA9 
X-CRM114-Status: UNSURE (   2.80  )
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
X-Spam-Status: No, score=-9.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,UNPARSEABLE_RELAY,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Understood. I've removed the off-list Reviewed-by trailer and will resend as v2 for review on the mailing list.

