Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D83FB606A31A
	for <linux-arm-kernel@archiver.kernel.org>; Tue,  1 Dec 2026 17:35:34 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=cR9aWpPM;
	dkim=pass (2048-bit key, unprotected) header.d=collabora.com header.i=@collabora.com header.a=rsa-sha256 header.s=mail header.b=BqXVkM8/
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:Message-ID:Date:Subject:Cc:To:From:Reply-To:Content-Type:
	Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
	Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=RC23rZTkWFguF60UWFrZL5AJ68f8f4KqOE7jhQgmbGA=; b=cR9aWpPM7i1xrCcwoYbl0Zn4op
	tXy3EvSJ976iZnYxh3FyxKZ8VV+j3p2UiuIWMWVY5ORFf7F0EE7d59WiFOwzg0YBpv0OXKz0hs8R/
	PioKG7b509Zvhy8OZ8RDdaJZZ8foNi+VHYgHsnY8wVSe4PWr1p/1CYYYm8AeU5ZlGaunAQlzn8Z+W
	Iv+sQeYTFCm3ZNpq5HthY76Y7zC7v+VmqCZ4cr/TUWGXGg6Uk6mnHdm/ehEUqDUC+sG30Tlnl57M6
	khREem+svFx2njBbqOHSyubVVUlVs9oipXtAFYN5ppsLPst3/OAiMe0qMSMelL8pn8nhkTibe1MSq
	sMq4qF9Q==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYR83-00000008nwn-1HSH;
	Tue, 01 Dec 2026 16:54:55 +0000
Received: from bali.collaboradmins.com ([2a01:4f8:201:9162::2])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYR7z-00000008nrE-2wMM;
	Tue, 01 Dec 2026 16:54:53 +0000
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=collabora.com;
	s=mail; t=1796144088;
	bh=44TwEA5JjhjBZBej+UMuwVkOqW05JqBSP1gZiie117I=;
	h=From:To:Cc:Subject:Date:From;
	b=BqXVkM8/jWFOqbqTbN8FkUaMmL4u8I+KRcHD3u0iWeh+ILVqY7b8Jp5q3Wv+qMBNA
	 hLJOYf7CExpbW4VgPf2t9Ui4dyQ+whws7Jp7Ifp8280XF0/c3QsiSYrZmnPYAADW+B
	 fgfKhzbrRz/UAsi5DjnsO3IIPDqA8zMc88d/Vvy5NRYATLBpH8xSkUlwk18WhP3v0N
	 J/at63KvJp/i2M6SSGCAyHiiPSc9lz6upzxl1yofR8SumWY2Yx1qMhVCNeL2AP5qSb
	 kIUHsjuV06fIDBGdQRoxQau4OUcGzYpXyP4p2r/Etp+py13tYwWwNAtZmyBd3yGCrQ
	 RKZU9bJYmrdIg==
Received: from benjamin-XPS-13-9310.home (unknown [100.64.1.43])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	(Authenticated sender: benjamin.gaignard)
	by bali.collaboradmins.com (Postfix) with ESMTPSA id D0D5417E004B;
	Tue, 01 Dec 2026 17:54:47 +0100 (CET)
From: Benjamin Gaignard <benjamin.gaignard@collabora.com>
To: nicolas.dufresne@collabora.com,
	p.zabel@pengutronix.de,
	mchehab@kernel.org,
	heiko@sntech.de
Cc: linux-media@vger.kernel.org,
	linux-rockchip@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	kernel@collabora.com,
	Benjamin Gaignard <benjamin.gaignard@collabora.com>
Subject: [PATCH v1 0/2] verisilicon: Get ride of useless structures
Date: Tue,  1 Dec 2026 17:54:40 +0100
Message-ID: <20261201165442.235578-1-benjamin.gaignard@collabora.com>
X-Mailer: git-send-email 2.53.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261201_085451_964952_EB1640AA 
X-CRM114-Status: UNSURE (   5.62  )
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
X-Spam-Status: No, score=-13.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Some fields are duplicated into multiple structures, move them into
a common structure and remove structures which become useless.

Benjamin Gaignard (2):
  media: verisilicon: Get ride of hantro_av1_decoded_buffer_info
    structure
  media: verisilicon: Get ride of hantro_vp9_decoded_buffer_info
    structure

 drivers/media/platform/verisilicon/hantro.h   | 26 ++------
 .../platform/verisilicon/hantro_g2_vp9_dec.c  | 63 ++++++++-----------
 .../verisilicon/rockchip_vpu981_hw_av1_dec.c  | 34 +++-------
 3 files changed, 42 insertions(+), 81 deletions(-)

-- 
2.53.0


