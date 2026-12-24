Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3E54C606A680
	for <linux-arm-kernel@archiver.kernel.org>; Thu, 24 Dec 2026 18:44:24 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=jlqJ8Fww;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=e8qBtt77
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Cc:To:In-Reply-To:References
	:Message-Id:Content-Transfer-Encoding:Content-Type:MIME-Version:Subject:Date:
	From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=nOL/u3rEtx4tB0XblZLHw14xKgoWzLtWXeewsIErvww=; b=jlqJ8Fww9AREDB
	YzRMPHrcmLpXxaNAO10j/CGLIIns4dRpKaG+UC1OC0Jxr9kzQFV05SiDjLL798MPGO2hLyuKRGjPW
	w1Z43DS4um6B1MYoL60nroqXPDqcOzUWooMlNNgLroqOw96RQBMeJoopDUS1yVogW6K1E1LHdUNLz
	MRNM8x0ErdwOX9aUXT7suZ368EkiUMMljKziatf6Nl+A/tihPVBlPl3g7D2MNqPtXlImjSgXVh/DF
	kFPYmDsElNPeBORKVFH9QQQwGwmbcySMx1PsJy7wrT1GyoF6yl5+cgJhQCAVAFJPWe8RJ91GtVE6D
	g20lwbqUmgIgKz4pDHHQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgnnW-0000000Fd7Q-0O3d;
	Thu, 24 Dec 2026 18:44:18 +0000
Received: from mail-oo2-x03.google.com ([2607:f8b0:4864:31::3])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgnn1-0000000FcpW-2LAz
	for linux-arm-kernel@lists.infradead.org;
	Thu, 24 Dec 2026 18:43:48 +0000
Received: by mail-oo2-x03.google.com with SMTP id 46e09a7af769-866a9a463d6so213486a34.0
        for <linux-arm-kernel@lists.infradead.org>; Thu, 24 Dec 2026 10:43:47 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798137827; x=1798742627; darn=lists.infradead.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=nOL/u3rEtx4tB0XblZLHw14xKgoWzLtWXeewsIErvww=;
        b=e8qBtt77yjxXX52cIbMTKedNEE15hNL5+zpTdEDmJXSVZhf/ZOo3hpurv6TcxSvMy0
         M+nji2HAOUgDrJfDv8D3+gtFzcOIyedX/pOBXmM3K+kAfw1SXab8b9cRw2hXQH1yyfj9
         scUYhjgpq8WrfX+NChFSrqgrNjjIwT9JhsFauF97LGLyT8TPbZn0/nTaigTOrGY0Cfc2
         E5maEAMbym61BPFOTTEXSRIq60Dl+i80sbXLurjS/EejHF87v38huEShWFyvZ7lC5Q5x
         d9khHbQa+WludzNyIxHmN6dt210IX8bBAuEfJTJRbIRn4CQYWVd2jZqnVjeYP2LjObsz
         p7Ig==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798137827; x=1798742627;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=nOL/u3rEtx4tB0XblZLHw14xKgoWzLtWXeewsIErvww=;
        b=oF73QqWOxku+DGbxCTCQHanSZr2hz8tV+1pKEIIN38w4SWzOm3ic/aptUNLKaWR2fc
         KciPU9S0UdnstsvvQ1G6FHNL0mWVchbBq37oH4nQdTYOFIfsVosHrMkBrooIgv4BKjg/
         Ljt9ZCDt71Hpcdr2smMf6LhwK/bXestTHpfvap8kNPTH0In70gfNmcGfgiUSsjH+7QlV
         sYIWrv01HtSqN6Q4xUcDv5fK85eBkdGWotHh0YHqVCf7KwbWhPLu3ufkZI0Pd72IMpd7
         Jp+jvDm8Qv0KEubCWOrypOssS11JGvq2gUbFAHqWFD4k6qozxMsO7UBN2fa0jfK0Mdu4
         zRGA==
X-Forwarded-Encrypted: i=1; AL+hErHb9eosYp25AR2WX4fVHmTwcsTlccZVi4rVyapPsnF45CEHTpe3tXKry79mfOGIjKwzHxYrhJoeoEObHDKiVm81@lists.infradead.org
X-Gm-Message-State: AB4q+uGDwNUwgoXJwWk9gUw2o0BCXKQ/XZKiccdA97C6bxCMiCytm4NA
	gxOMnsB9Q3UmETAnY2P0e/wdB+al0R4k7Y48gKBdMGR2ML/cV1Eqcosu
X-Gm-Gg: AZFdTZf6/sHkvnpoTGZpZZnHTyPE8+vnu/ZUt7l/FBULp/1NeG9sGXLkAUbVsPm9r01
	fEPMjL9FqPwg+bmjpj7u/DZuvcFf4Omh8+/NGH+DQF3diDz3jdlHDk1KcgEa+wWfxqoMlW4L/X+
	/pt+0sSiRcDG5knoxTTCPTMUl7G0+k2ePYBLTUCkGuOui7kMtKwkMDhjwIu4n5578hAWZv9BpaR
	OvhjjphtyrHRwD2e+AcFkfuanPkQWXq98JgTH6zJUMkNQYjw3w0cfbO60E2pTBffHRhszaJZpwb
	3IpQZt7dpbe2REZfZxtpooD6l529PTMCVd8rIIEYAE0XEGCy6WCFBUEFPRHNKXKKnNrxO6DR0XN
	AyQARR4J2NAUXmQXaiI9rPbkwdH+ol7DWIJAkS+IrXviqxLkDejUNkN35/QrbOTK3gyBIw3iv2V
	Xw5XGf5aw7nesImzuaRGyeb9+Fkhimthm+mh5D3EKp4FWq2W/oq6JSFpYR+xD2fYVICHgnhjFxX
	Lfg/vPCDZ2uCKzHmA8ekEUxhZBR+cu/OPYEGX1CLTj8WuWGRSQqD6byX5u9nJNICsG+iooCInP7
	KsOXziASmsDl35vo0DvqhZNUNUS1kN19l+LsHb+FUGmFnOtdrG4mYx5l
X-Received: by 2002:a05:6830:34aa:b0:862:a53e:6f51 with SMTP id 46e09a7af769-86684022a51mr6341516a34.11.1798137826877;
        Thu, 24 Dec 2026 10:43:46 -0800 (PST)
Received: from [192.168.0.98] ([50.26.120.197])
        by smtp.gmail.com with ESMTPSA id 46e09a7af769-8664d1bfebcsm17808922a34.12.2026.12.24.10.43.43
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 24 Dec 2026 10:43:45 -0800 (PST)
From: Ryan Brue <ryanbrue.dev@gmail.com>
Date: Thu, 24 Dec 2026 12:43:36 -0600
Subject: [PATCH v2 4/4] wifi: mt76: mt7663s: re-enable the stat worker on
 resume
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261224-rbrue-sheldon-upstreaming-mt76-sdio-suspend-v2-4-1ee107d895d8@gmail.com>
References: <20261224-rbrue-sheldon-upstreaming-mt76-sdio-suspend-v2-0-1ee107d895d8@gmail.com>
In-Reply-To: <20261224-rbrue-sheldon-upstreaming-mt76-sdio-suspend-v2-0-1ee107d895d8@gmail.com>
To: Felix Fietkau <nbd@nbd.name>, Lorenzo Bianconi <lorenzo@kernel.org>, 
 Ryder Lee <ryder.lee@mediatek.com>, Shayne Chen <shayne.chen@mediatek.com>, 
 Sean Wang <sean.wang@mediatek.com>, 
 Matthias Brugger <matthias.bgg@gmail.com>, 
 AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>, 
 Deren Wu <deren.wu@mediatek.com>, Wang Zhao <wang.zhao@mediatek.com>
Cc: linux-wireless@vger.kernel.org, linux-kernel@vger.kernel.org, 
 linux-arm-kernel@lists.infradead.org, linux-mediatek@lists.infradead.org, 
 Ryan Brue <ryanbrue.dev@gmail.com>
X-Mailer: b4 0.14.3
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798137815; l=1145;
 i=ryanbrue.dev@gmail.com; s=20260906; h=from:subject:message-id;
 bh=BpEdetYHG44WZT8XhI9hcCxuLxyiPUyK5QCglLTrCHA=;
 b=XDXpt/S0HkPfoYXVUJnUqRMr9Cs7dyMOILE+syYCGROOtpFyo+pnafS1jwZ+v0PVDr8d8M/Q+
 Qo4zwEp7ANhAOtytzBCp6zMwtKV9/7FlHNiqkQlBQcyh4ND74I2NrNN
X-Developer-Key: i=ryanbrue.dev@gmail.com; a=ed25519;
 pk=KsUvVaP//v/2q+ZBuacc7cLbsyEYn+AD71Sn28oZWKo=
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261224_104347_607970_E303D19B 
X-CRM114-Status: UNSURE (   9.30  )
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
X-Spam-Status: No, score=-16.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,
	USER_AGENT_GIT autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

mt7663s_suspend() parks the stat worker, but mt7663s_resume() never
unparks it. After a resume TX status data is no longer processed, and the
next suspend warns in kthread_park(). Unpark it, as mt7921s does.

Fixes: 92184eae1d5a ("wifi: mt76: mt7921s: fix workqueue problem causes STA association fail")
Reviewed-by: Lorenzo Bianconi <lorenzo@kernel.org>
Signed-off-by: Ryan Brue <ryanbrue.dev@gmail.com>
---
 drivers/net/wireless/mediatek/mt76/mt7615/sdio.c | 1 +
 1 file changed, 1 insertion(+)

diff --git a/drivers/net/wireless/mediatek/mt76/mt7615/sdio.c b/drivers/net/wireless/mediatek/mt76/mt7615/sdio.c
index e5708a66af76..6c60e7415045 100644
--- a/drivers/net/wireless/mediatek/mt76/mt7615/sdio.c
+++ b/drivers/net/wireless/mediatek/mt76/mt7615/sdio.c
@@ -247,6 +247,7 @@ static int mt7663s_resume(struct device *dev)
 	mt76_worker_enable(&mdev->mt76.sdio.txrx_worker);
 	mt76_worker_enable(&mdev->mt76.sdio.status_worker);
 	mt76_worker_enable(&mdev->mt76.sdio.net_worker);
+	mt76_worker_enable(&mdev->mt76.sdio.stat_worker);
 
 	err = mt7615_mcu_set_drv_ctrl(mdev);
 	mdev->pm.suspended = false;

-- 
2.56.1


