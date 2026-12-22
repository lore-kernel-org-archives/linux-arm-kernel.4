Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9C4C2606A33E
	for <linux-arm-kernel@archiver.kernel.org>; Tue, 22 Dec 2026 05:30:44 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=pgnLR/g2;
	dkim=pass (2048-bit key, unprotected) header.d=gahingwoo.com header.i=@gahingwoo.com header.a=rsa-sha256 header.s=fm3 header.b=eRU5Xmsy;
	dkim=pass (2048-bit key, unprotected) header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=gQI9k9Mb
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=KB4MkDj3iT+zw0w1J0PjmFGDy9p3ycqNrHbLg23Q7cg=; b=pgnLR/g2ktgcXf
	QlQaIkw6CAvG9WcCmFIvZn0dR3JHKg02KVYT/m03VpIomrOYfE75bP7TtcMtpfKI7AQrBPXVvu25E
	U8w3YuNWaW+0mxSqyEFWMiNrpmpjTa4EjGkdUQRNBG74m4LHvBBnLQaHjuv7cGsraFQwYhTDQL0tM
	Iqy4QszrElCJpFCfajrJzReajrBol7Prrkt/PdaPKjp2QUf0Vjw4zHo8m6Xu4TH7Xs7nqju+uEbsq
	idNIqw0GqeXY63mQtHcXrEGTermHymnb0DnxygU+8u8O9pJYRH8bUynVWm/vOcSgPITlStrxiRyXR
	1Jh3X0gTKe9G5804pEQA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfsSM-00000009kmw-2Aos;
	Tue, 22 Dec 2026 05:30:38 +0000
Received: from fout-a2-smtp.messagingengine.com ([103.168.172.145])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfsSI-00000009kjx-0iry
	for linux-arm-kernel@lists.infradead.org;
	Tue, 22 Dec 2026 05:30:37 +0000
Received: from phl-compute-04.internal (phl-compute-04.internal [10.202.2.44])
	by mailfout.phl.internal (Postfix) with ESMTP id 5A526EC02D6
	for <linux-arm-kernel@lists.infradead.org>; Tue, 22 Dec 2026 00:30:33 -0500 (EST)
Received: from phl-frontend-04 ([10.202.2.163])
  by phl-compute-04.internal (MEProxy); Tue, 22 Dec 2026 00:30:33 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gahingwoo.com;
	 h=cc:cc:content-transfer-encoding:content-type:date:date:from
	:from:in-reply-to:in-reply-to:message-id:mime-version:references
	:reply-to:subject:subject:to:to; s=fm3; t=1797917433; x=
	1798003833; bh=KB4MkDj3iT+zw0w1J0PjmFGDy9p3ycqNrHbLg23Q7cg=; b=e
	RU5XmsyuDeIeLW1XtOkUroNgcTbI0CNllxENeccYp8rl0mIBrKJ28aG1FKAsvqjL
	1uDBot0A8qSbmMJlxpmTEjrjD0MlAOEarcvZjTVy8CNlzm2I5mKeR2FLg6QZFW1w
	JF3lL2NwLZgWni3BejcFXxrgkv9Jo9UGxYoDXDSmP+SZOu0WuuNfgNRGZUYZ80nm
	EP5fxlkNJWKdZ/Tfi66cjbz+xOjazgXnzZuVZ7/D6ykdG80deVs5oN3riOMqdj6L
	hMyn3yJ/RLE+ek4tTIKFNR4JmGoSax9X4FnncsYgyXMyeMnpMbn9lLFX6fV+VnxH
	prZPGAveEYEl4E/i2LLHA==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	messagingengine.com; h=cc:cc:content-transfer-encoding
	:content-type:date:date:feedback-id:feedback-id:from:from
	:in-reply-to:in-reply-to:message-id:mime-version:references
	:reply-to:subject:subject:to:to:x-me-proxy:x-me-sender
	:x-me-sender:x-sasl-enc; s=fm1; t=1797917433; x=1798003833; bh=K
	B4MkDj3iT+zw0w1J0PjmFGDy9p3ycqNrHbLg23Q7cg=; b=gQI9k9MbybaVXBCBb
	DS70MgJy0abNK5xVQg0H2upH/1jFzQoqXDaNW5QxSZrmbdjqipHPuZo2l8iM3pg+
	6kMfnUfyOn2zS2I/UWFEJtbXo5jW4q81GC/mqpBEYtT9Gk3bIXnfHJ8CERwIZmkr
	M/f3kTRLGyiGjqbkPnXb0y72C63Z8f3HZ+C8w54HxfYzO3QYDVlcgLhmmVPnc96L
	9J/GuLumxkAnA7FHV99IjKx1JJR/2i4ItZdfUol5yMLwTk1W2lzCBNlIHu8K9Eu2
	rPGHOY7wRBL8q2ZAEBrA/UCJQ/XEzOqdaTcF4LDfCZ1hdwdtJM2J8YtktUfySiB+
	LQ0jA==
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=sign d=gahingwoo.com a=rsa-sha256;
DKIM2-Signature: i=1; m=1; t=1797917433; d=gahingwoo.com;
	mf=PGdhaGluZ0BnYWhpbmd3b28uY29tPg==;
	rt=PGxpbnV4LWFybS1rZXJuZWxAbGlzdHMuaW5mcmFkZWFkLm9yZz4=;
	s=fm3:rsa-sha256:cH5W5dQSNW4DgGL5vxfLRYrXwuVNH2p+zcBRG13SVGbcu19
	6saEovB3EeCuvy15f2b1sXAUiWtWQQKj4Koayfrhnb5VfrS2jmjXRxCVwfgpZ6yF
	MIjJDu7Mge96eb/dKWgnJSBj7n9GgfeSQD6do/ytJBw4YakJ4v52j/q5w68uYbIR
	RvIzyEY9erXuE/HNK95BFM0Ll5sv31eJF2UKXSXIKVg2Yw9WYk7Pn5O+ydzBMqp4
	vs0wTT71IhlpJqWO4IMWfh5Fx97EsSmYIMZgPx8PDnaVE58TsnjfDPBHrSu0PtQv
	HZDpSfVhjNZqmOzmcKXv+A9kEe8Gr/bWr+AjZlg==;
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=mi-m=1; hc=11;
	hn=cc,content-transfer-encoding,date,feedback-id,from,
	in-reply-to,message-id,mime-version,references,subject,to;
Message-Instance: m=1; h=sha256:WIWhUgrNRuR5lQJhzfq4Qh0WVvQBsdVmERED/70QdNQ=:Eswmbjsmzf2l4m0Wj4gq0j3R1p+kKv2WY5Asd1GhgjI=;
X-ME-Sender: <xms:-Aoqa3OWmHkfbuB8R4CExo3lVVQexhLd2ZbQ19Whr6ork2fP6uCL6g>
    <xme:-Aoqa8VImOddeHs4cHSaSBxJLgmEx70a_vEVudXHZB434Tl3W3uSpLRvguQbZvHHu
    x0yFWITpISHitFpeHNHd5CPeFjS8WDSJoiVL65awsG4cx-VnkpTHpJ4>
X-ME-Received: <xmr:-Aoqax17rfS-H6EbO-isxlBv2aaA0SxRSrpddPk_AvYfe9F5GM1ga5WZIa_qEvFVWRiSXqC5Nti9aIOZBhkhnddlrLl6PXoGrzZFQUepFQ>
X-ME-Proxy-Cause: dmFkZTEJRVVb0XZvEkVBi2LWgQ+2xDVIahvC8JEiFm6m8IpCC7ihvVJI5tr/pWcMnnCVH+
    luUCYZvCLBQdDvtNVzjryWg9RXiIXyFUQwyzJeOxhODs9JxnrOlxE8L03FlrX4b9l7The7
    nb3EOHfVbyvz3rcO1plDTnmVehRQjU5pqufnTxtOLp7u1kMB1syC9IuZdIzkwlAtbVNIr4
    gkHSoxlhLgOPzQoaP6/rGBpFxw52IavEb93K+ur+X/jvuuwObbe2yFdj/YKg7P61iLIvbW
    8u5jTfX5MqL17rfoyBZonpLNLs8sWOan6ZN15hc7YGflClJjUmWNl3SXACqK4dNjEKZwTx
    +HEr8FU35af7Luum8n5GdW53WcdztJxNnSou34pWzxzYX7sw1vQHo9XQw8jgGf2dl6ilHv
    Bm03bepckq4kul8yfuOnzCKzFoZGji+Qq1grOxERmnErcmQjhK3U/N3zJUpX/6UC8D8dZ/
    ayCGmhqPsvBkF+ixcse7NdICdkErcMPbr63sZaMeCU7gttEgLf7L0FViUHaEmVkLneY6uu
    fP2bp5qvd2WBhwfVLDCjEccxlsaLhYMUH5rLesgBzOKUCt6zm1zhg7JucRsFPqddkB6uky
    d7fFV6kcLAZEPzDazDR2UKHUKF/C7WQDj2RXIJ/Q4mruurOCbmH7im1PQk7A
X-ME-Proxy: <xmx:-Aoqa1s01fzpqa3KQVSZ8bE1khSdues5zdIOfvD3vKVtY2rbhco0Ug>
    <xmx:-Aoqa5Se7TAUX3iDNTI1fJMj-kvtvkUqwatVX1jRI3BX1Uj5Frdv1A>
    <xmx:-Aoqa3BJPaxJBXcCu1Z5mPy33ugbMoPpzzW9DeON_InK98tbtAEcHg>
    <xmx:-Aoqa7ycOkOhotc_dsUvmnBTt_FGbZokOoiKE5Io7WShmaQlQBY2mQ>
    <xmx:-Qoqa76d3IitbBcDO4SPeg-5MKPzGvmBU6kEzz3rjCRIQ3dh0GS8BxfP>
Feedback-ID: i7a5e4b5f:Fastmail
Received: by mail.messagingengine.com (Postfix) with ESMTPA; Tue,
 22 Dec 2026 00:30:24 -0500 (EST)
From: Jiaxing Hu <gahing@gahingwoo.com>
To: tomeu@tomeuvizoso.net,
	heiko@sntech.de,
	robh@kernel.org,
	krzk+dt@kernel.org,
	conor+dt@kernel.org,
	joro@8bytes.org,
	will@kernel.org,
	robin.murphy@arm.com,
	p.zabel@pengutronix.de,
	ogabbay@kernel.org,
	zhangqing@rock-chips.com
Cc: ddrake@baylibre.com,
	royalnet026@gmail.com,
	sidong.yang@furiosa.ai,
	ulf.hansson@oss.qualcomm.com,
	abel.vesa@oss.qualcomm.com,
	sebastian.reichel@collabora.com,
	chaoyi.chen@rock-chips.com,
	shawn.lin@rock-chips.com,
	finley.xiao@rock-chips.com,
	diederik@cknow-tech.com,
	alchark@flipper.net,
	leonard@lausen.nl,
	vlwwwwww@gmail.com,
	jeff.hugo@oss.qualcomm.com,
	dri-devel@lists.freedesktop.org,
	linux-rockchip@lists.infradead.org,
	iommu@lists.linux.dev,
	devicetree@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH v19 1/7] accel/rocket: factor the completion tail out of the IRQ handler
Date: Tue, 22 Dec 2026 18:29:40 +1300
Message-ID: <555180581739a280e44e67270449114f14b77693.1797916149.git.gahing@gahingwoo.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <cover.1797916149.git.gahing@gahingwoo.com>
References: <cover.1797916149.git.gahing@gahingwoo.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261221_213034_287428_AFAB6098 
X-CRM114-Status: GOOD (  11.59  )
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
X-Spam-Status: No, score=-19.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Move the part of the IRQ handler that starts the next task or finishes
the job into rocket_job_next_locked(). No functional change.

Signed-off-by: Jiaxing Hu <gahing@gahingwoo.com>
Reviewed-by: Igor Paunovic <royalnet026@gmail.com>
Reviewed-by: Heiko Stuebner <heiko@sntech.de>
Tested-by: Sidong Yang <sidong.yang@furiosa.ai> # RK3588, ROCK 5B+
---
 drivers/accel/rocket/rocket_job.c | 30 +++++++++++++++++++-----------
 1 file changed, 19 insertions(+), 11 deletions(-)

diff --git a/drivers/accel/rocket/rocket_job.c b/drivers/accel/rocket/rocket_job.c
index 4a5c6a425254..eed443c8406d 100644
--- a/drivers/accel/rocket/rocket_job.c
+++ b/drivers/accel/rocket/rocket_job.c
@@ -371,6 +371,24 @@ err_put_fences:
 	return ERR_PTR(ret);
 }
 
+static void rocket_job_next_locked(struct rocket_core *core)
+{
+	lockdep_assert_held(&core->job_lock);
+
+	if (!core->in_flight_job)
+		return;
+
+	if (core->in_flight_job->next_task_idx < core->in_flight_job->task_count) {
+		rocket_job_hw_submit(core, core->in_flight_job);
+		return;
+	}
+
+	iommu_detach_group(NULL, core->iommu_group);
+	dma_fence_signal(core->in_flight_job->done_fence);
+	pm_runtime_put_autosuspend(core->dev);
+	core->in_flight_job = NULL;
+}
+
 static void rocket_job_handle_irq(struct rocket_core *core)
 {
 	pm_runtime_mark_last_busy(core->dev);
@@ -384,17 +402,7 @@ static void rocket_job_handle_irq(struct rocket_core *core)
 		rocket_pc_writel(core, OPERATION_ENABLE, 0x0);
 		rocket_pc_writel(core, INTERRUPT_CLEAR, 0x1ffff);
 
-		if (core->in_flight_job) {
-			if (core->in_flight_job->next_task_idx < core->in_flight_job->task_count) {
-				rocket_job_hw_submit(core, core->in_flight_job);
-				return;
-			}
-
-			iommu_detach_group(NULL, core->iommu_group);
-			dma_fence_signal(core->in_flight_job->done_fence);
-			pm_runtime_put_autosuspend(core->dev);
-			core->in_flight_job = NULL;
-		}
+		rocket_job_next_locked(core);
 	}
 }
 
-- 
2.43.0


