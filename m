Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8D24C606A31A
	for <linux-arm-kernel@archiver.kernel.org>; Thu, 24 Dec 2026 15:04:32 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=oTbDEeJ1;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ks2l/m7f
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=zTeaCySuh0Uhe5OKE7alLlm5Oxb+HItYJfVLJ6VFKtg=; b=oTbDEeJ1/5h4Ik
	LsSwTD+eAXXCX9NH/WLd1N9atr+2bfEsIDvYyaz3UcK8Ia6srDBZxatxo859wK7BNU32rWJ8B1kTj
	MD+y80RwKh3LuAby3Yj4p0yBirYLbCcEkc2Ak86hTBQVPVzvRLn0/zo2TWFdUyiXEMouaFax8ZLbN
	yuHZHAbxceCt7Je1MIHWN/XlHoq52Jxezem1H28Ye4ELi/nm6aE+VTRRZwOKVjkXIQ8M+SJPOkkdj
	xvhi1kB6dkkz/aTlmJ10FAMc+aJwf8XKnbxF/xdrO1MCq4JzS9lMTubiiSlHdTKF0k425Vl7jmCAl
	OxhTL4fIuzpzmP8nnAUw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgkMj-0000000FKFY-3lbS;
	Thu, 24 Dec 2026 15:04:25 +0000
Received: from mail-pg1-x530.google.com ([2607:f8b0:4864:20::530])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgkMh-0000000FKEZ-3tnk
	for linux-arm-kernel@lists.infradead.org;
	Thu, 24 Dec 2026 15:04:25 +0000
Received: by mail-pg1-x530.google.com with SMTP id 41be03b00d2f7-ce3fbd1c7a1so1353394a12.0
        for <linux-arm-kernel@lists.infradead.org>; Thu, 24 Dec 2026 07:04:23 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798124663; x=1798729463; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=zTeaCySuh0Uhe5OKE7alLlm5Oxb+HItYJfVLJ6VFKtg=;
        b=ks2l/m7fapRr25lSYtxM4mIvj0+qXE/Gh0mJ747te+MWqaCe9UiTdyS9Khb2Ns7TZu
         7Ssn+iFcWYw+hp49BR5SiqIQ216M/7ML7JJafv28d78IDQI0ElluI5/CBref2ARayRAo
         +h9mEyEOGpA4Bj3Kq1CQNXeSjT8sZTmTFDMnVKJltqzGodxtiwZ0qkaIYCYMf4u20syI
         aTa1bScLCb84nhVHC6W6GZ5jRcbeZ5bwegifd7//IowmoH1P96EGRUEfBznf45Hi9gUq
         qT+u+NE6OO2mIWVQXvbuVeOjcp9TN+iRr+SF4k89wKJRWNL9DBwCbbhbeLp/foHcYong
         qpNA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798124663; x=1798729463;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=zTeaCySuh0Uhe5OKE7alLlm5Oxb+HItYJfVLJ6VFKtg=;
        b=Gw9IQ6gKye+jfTGLwoLep8C3M4a/B4UoQ0bDfpz/PCMI0w6p50oJrPWzqxQV7lcY45
         9K1cuuBVGjssqsH+5t07IKotyRec9DKpTQh/Z8Ld0PUOik2nC5nxJmMbQq6k3Ck8eFDd
         9ohoZTEXmfyvLXEjh6yp6G4t3iRoY3nwx7DE0oA74kkMPSzfoEdjb16tT2q0KMXhkJ/X
         cWXLd1jhJvJ/AuIXblVDEzO1xSBYkxZUzZS03ZETdBUaDtwqN/CqPapSmv1nCDPzywns
         3hP1dvq89Z5eaWTx815jHdMUn+XdaBdFrJ5Y8Zj9tUblMx4HzxnRAdSrbKcKbXzlnUqs
         EVNQ==
X-Forwarded-Encrypted: i=1; AL+hErFeBY4iToiebueEkGfVvbb2+NIXeGu8SuGyYhWRzlYo1BgmaEt1q1QUA+R/RKjaj0eC14vcaFNGuT6DwwUYMUKh@lists.infradead.org
X-Gm-Message-State: AB4q+uF+JjsGrYCpareKvjJ9oIoRx24xL86k0P3YnP50nyS4TnfHTK7B
	vOgjyaaBm8cSRvKVWlViRmvABH471QlYYu7r6xAbjfFyPilbuH7UF5ko
X-Gm-Gg: AZFdTZcd7q7f24b1K88NAdGD9CjdFZVsMMW+GAMJy334GZWXXuGwfy11sUNdHTbZuQP
	EsVQGmC9OeaVZOujgzqhjlL25qPlNyqig1hurWqONK54mnxMQ7rYTttc1zAxH9dtv0O6qlphyfr
	h7GfLuPLi+UVeb9xHtmv4XpkSAjGf0QkmSGoSnDonp5NuKI+knTui4PYOBLkcj8KTv8KQJIslcK
	iuLXsK7f6KSCgaq4w2URPNdz+Yqi9aaW2v4YJHowYp6/RsTmUJiL0dzwYcz3OqSItul/UUWls25
	U6gmdKXliCYVosOxwWpB/Cr5nw1QvPc1NdvL5H7YvJr5+2IHMYT+qdFTOqgLy3mf+Lkm91lsmkc
	2pR0U3pdvv7xDuV9m2DNZId6NDHosxYElyMjR6Hg6V9SDyFWvbZEltNg8h81PhDQbiMxe/r0JPH
	VpFDl09bZbyky9l9MuK4yzRqIzvw1/ps/O4YTAuYu9fkZ3yIBU4P9bRN33tCb2u09dAqH2wOM3p
	PAVi3OHcRSHMnNA3wH1RVsjHpRDKh2/03Ve9CcP+5b9bgprEHY93Ti0r9iDewGf77dttEAn8Vdo
	BKpJtJhSK5miPY6zQi32Z78xaO8wcHtKF70kG3WGNEwhDb0bT6Sq2ogCRd/MI+vVes2ZTHf+Gq2
	eHQShNtR7XKiR8s9UyTwfLnjoDAuUVJcODom/9Y43ubxqFFgQhw==
X-Received: by 2002:a17:90a:e7c7:b0:3bb:8691:cc99 with SMTP id 98e67ed59e1d1-3bbbbbc87f3mr7913721a91.59.1798124662769;
        Thu, 24 Dec 2026 07:04:22 -0800 (PST)
Received: from localhost.localdomain ([2405:201:301c:f8cd:18ea:31bc:2e02:6ee1])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3bbd1ef9af6sm6797720a91.1.2026.12.24.07.04.19
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Thu, 24 Dec 2026 07:04:22 -0800 (PST)
From: Aryan Sinha <sinha.aryan03@gmail.com>
To: Raspberry Pi Kernel Maintenance <kernel-list@raspberrypi.com>,
	Florian Fainelli <florian.fainelli@broadcom.com>
Cc: Dave Stevenson <dave.stevenson@raspberrypi.com>,
	Jai Luthra <jai.luthra@ideasonboard.com>,
	linux-rpi-kernel@lists.infradead.org,
	linux-arm-kernel@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	Aryan Sinha <sinha.aryan03@gmail.com>
Subject: [PATCH 3/3] platform/raspberrypi: vc-sm-cma: Drop unused fd import path
Date: Thu, 24 Dec 2026 20:33:36 +0530
Message-ID: <0b3d77c48ede41bc669f95f4a0d18ed964c74c16.1798124500.git.sinha.aryan03@gmail.com>
X-Mailer: git-send-email 2.46.0
In-Reply-To: <cover.1798124500.git.sinha.aryan03@gmail.com>
References: <cover.1798124500.git.sinha.aryan03@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261224_070423_969240_6EDD7E57 
X-CRM114-Status: GOOD (  13.51  )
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
X-Spam-Status: No, score=-16.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

The only caller of vc_sm_cma_import_dmabuf_internal() passes -1 as the
fd and has already checked that the dma_buf, is not NULL. The
dma_buf_get() branch is never used, and it also checks for NULL where
dma_buf_get() returns an error pointer.

Hence, Remove the fd argument and the dead code from here.

Signed-off-by: Aryan Sinha <sinha.aryan03@gmail.com>
---
 drivers/platform/raspberrypi/vc-sm-cma/vc_sm.c | 11 ++---------
 1 file changed, 2 insertions(+), 9 deletions(-)

diff --git a/drivers/platform/raspberrypi/vc-sm-cma/vc_sm.c b/drivers/platform/raspberrypi/vc-sm-cma/vc_sm.c
index d9535b88f..e40c801f0 100644
--- a/drivers/platform/raspberrypi/vc-sm-cma/vc_sm.c
+++ b/drivers/platform/raspberrypi/vc-sm-cma/vc_sm.c
@@ -404,7 +404,6 @@ static const struct dma_buf_ops dma_buf_import_ops = {
 /* Import a dma_buf to be shared with VC. */
 static int
 vc_sm_cma_import_dmabuf_internal(struct dma_buf *dma_buf,
-				 int fd,
 				 struct dma_buf **imported_buf)
 {
 	DEFINE_DMA_BUF_EXPORT_INFO(exp_info);
@@ -420,13 +419,7 @@ vc_sm_cma_import_dmabuf_internal(struct dma_buf *dma_buf,
 	int status;
 
 	/* Setup our allocation parameters */
-	if (fd < 0)
-		get_dma_buf(dma_buf);
-	else
-		dma_buf = dma_buf_get(fd);
-
-	if (!dma_buf)
-		return -EINVAL;
+	get_dma_buf(dma_buf);
 
 	attach = dma_buf_attach(dma_buf, &sm_state->device->dev);
 	if (IS_ERR(attach)) {
@@ -770,7 +763,7 @@ int vc_sm_cma_import_dmabuf(struct dma_buf *src_dmabuf, void **handle)
 		return -EPERM;
 	}
 
-	ret = vc_sm_cma_import_dmabuf_internal(src_dmabuf, -1, &new_dma_buf);
+	ret = vc_sm_cma_import_dmabuf_internal(src_dmabuf, &new_dma_buf);
 
 	if (!ret) {
 		/* Assign valid handle at this time.*/
-- 
2.46.0


