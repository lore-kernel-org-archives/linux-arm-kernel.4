Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 64910606A322
	for <linux-arm-kernel@archiver.kernel.org>; Thu,  3 Dec 2026 17:05:04 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=kUNRtKpc;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=fXpwB70R;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=iL+TOX82
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:Message-ID:Date:Subject:Cc:To:From:Reply-To:Content-Type:
	Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
	Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=y+AP30OWuL7tfYApGUMw9Zhnx0A4ISlLqlSJd2xrQqY=; b=kUNRtKpcir4jR567tz/iPdbgBr
	p6txFbckAiMzeDLwdneW80xXNN7teGBs4Q14VpNgKcf/ZyJbFRMa6Bh9znSBV/nRD8S2BkOYJqfoQ
	Yarn2OGYtKmDaEg41rdIb5mWWP7W0nnPWffC0FLb/EM0Z+bz7YJ79Qc/WI1hi3jNk2cfn3mnwNjbk
	w+jaZ4MeLdGqWWKE7v7JHHTz8mFaHnAvXzlIXG1sMnEBaZCYnB/FBqEPAkqljH7yy8tuDG2zQdV0f
	dU6XwRn4/T1kqCorSnwDjIHKE7KUBO8TIGLksKpjEmcIvLEkXB9v6HElPek3QN5iSdoQjNoHJDAVq
	BpfPif6A==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZAEm-0000000FMvc-15su;
	Thu, 03 Dec 2026 17:04:52 +0000
Received: from mx0a-0031df01.pphosted.com ([205.220.168.131])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZAEg-0000000FMtm-45Wk
	for linux-arm-kernel@lists.infradead.org;
	Thu, 03 Dec 2026 17:04:49 +0000
Received: from pps.filterd (m0279866.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B3FmJ2h3444737
	for <linux-arm-kernel@lists.infradead.org>; Thu, 3 Dec 2026 17:04:46 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:date:from:message-id:mime-version
	:subject:to; s=qcppdkim1; bh=y+AP30OWuL7tfYApGUMw9Zhnx0A4ISlLqlS
	Jd2xrQqY=; b=fXpwB70Rj0/n2Ujn7l/iPPCAQnpwsPheyE2gORF47GEhDbd6KIq
	DQH3UR5FkOWm0ISkxMFl46Qi//3+vvZUGQvzNVHypjCkpL1RockArrMuG/qhcN2W
	ZGD7ThFTbLCD7Sjuz02FE7aQZZRjeKx57l1WCVjxprGMFY5I9/wMSRreYsfjpUkN
	Fr41f7zFsIEToyYICQ7vzGaeej8vhlY53+skhmgkwrsUap//zemYa+eIaBpCj3C4
	p9DKI1WsagNtyDafx/6vicdZX7XxxXx5/JYPG9J9e9UUoEA1d0LfhXnR0GTQd+ac
	duZa4cQc4kL+o18SqYDnmkt82+ai5NAaF7w==
Received: from mail-ua1-f70.google.com (mail-ua1-f70.google.com [209.85.222.70])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jb28gay0n-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-kernel@lists.infradead.org>; Thu, 03 Dec 2026 17:04:46 +0000 (GMT)
Received: by mail-ua1-f70.google.com with SMTP id a1e0cc1a2514c-99077a0be0bso3912382241.2
        for <linux-arm-kernel@lists.infradead.org>; Thu, 03 Dec 2026 09:04:46 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796317485; x=1796922285; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=y+AP30OWuL7tfYApGUMw9Zhnx0A4ISlLqlSJd2xrQqY=;
        b=iL+TOX82+IycWi0ZgUSy/2M86VFq+gaz5y80eKRy0B+wPcWLp8skifaTxbsBPq/A4Z
         xhZVkFTmy1/7zF86Uhn5dxNZSCarEOErohdtkEcxgv4gXxLgZx88fZYpvckgUS31cJ8Z
         mNwY+isIBC72yxM0O13z3ySO3WabtpdQ8mZ5G9BBM8xtOGs095MB7CyIxYk9UNi8H9GM
         w5UC6wRA0VUaDlshg/lzdoZOYF6cNv8VaxE3/14gq6kFRvZpCnIP+6u+m5PdAPJCY0cL
         5wRiTikaWWhDPUwoC9Z6WFK0SvqG7HPyOHk/+9vzBfm8+CRDXUojsGPHcJr46hQYkkKq
         6BfQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796317485; x=1796922285;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=y+AP30OWuL7tfYApGUMw9Zhnx0A4ISlLqlSJd2xrQqY=;
        b=BWdPm/xVZgY313ph+RWH6VJ46oI89J/Hbjwy3XMsi5apR+98GhpMpNcec8mlhzt+qU
         0qw+5AX9uWhsvpksLIxLw6AwxmLP3GQcWAJpc2o2YjiUzy8CsHYctL+jSLwIfDownf1x
         zsVv8LAf4rXvi+8NN6w4WsMh/nriTEvvKMnz8t2wHhfWn/dQCuzeWMYaMcgxkJZ9JFZ+
         fttTSZTwM2kI/4zfusKe2VMEtq7p3OHE3+nTsP/sJIXksRoM8Ak0XqdDJz/FGRVYMj3P
         aKTunVK/1TQ41cLCQNddOflxIa9Ru/FZKUzYP06PJ6z7xcziXCW88yE1wiWvlw6z68cR
         zSXw==
X-Forwarded-Encrypted: i=1; AL+hErGx+7kiqadYlqWBrp2t2wVXPdvGO8DRPycUtMh7bdePbcovlzgtCcjGNjr4+oeYIDLwxRhnpP3WjZqu1ubiWAdT@lists.infradead.org
X-Gm-Message-State: APuU4Z8A0v4p6DXA+4GK07y+AYfowzbAN0ybKmy2Q4DFXwN3Tv/N1XYD
	18If8isQgCHDsYCX6YxF5a7Y5AJWzBUW4crdN75jDARMikUqk084n+6O4FG1I8mt1SCmVXSelRP
	WgIqa+XJK24Sv4CHQCtE3MEf17FfPY09z8FZ/UPK2tGTEAXP2a2u0iM1B+Brqccid9k0cbNU/qd
	SG8g==
X-Gm-Gg: AZFdTZcDDHoMPRLocLS2ggFPjTomu2cSBGAaHdwqdSx4MsH1FEkowttW4SODw9v5WR/
	F/RsXq3bo+PLtC4jTLmRT1xvlYAf7d7F75MLYpPIcY77CY+26utPn5+wmEbOTMwNCb3HY5h5sIu
	BmxZ9cN26fXr2G4Al2m9SaOOwv5wsYgyQgowla4OqgG5ybwFCXCFZLSdJgzH950TWVf9ZyKgkL3
	ItdhPFCPCKUuXrIWuM1L3UHjp3egh2Y6pXmmJ/gKyHwVwj5oy0piM9E4+KX1VyklvjSHoaQG2SW
	RHl2h9lN90UYzBBzHdsHV2gjF+DdWqOtYCkPD3RzA/zqaFyBwjXeN4OGSLTrI+93G4K6mynUqJv
	8V1mavmIAAdU+Z/c7ntbv9eT1vl5JsAeOagfP9uwUhsiA4fCjnG8B6RFn5DUwcPSzsaW/OWgYDu
	4EO3XSo86U/I1pFngywT+hIn2J59Wi3TU=
X-Received: by 2002:a05:6102:6045:b0:7cc:33c9:b3d2 with SMTP id ada2fe7eead31-7d7397bd06emr23340996137.25.1796317485256;
        Thu, 03 Dec 2026 09:04:45 -0800 (PST)
X-Received: by 2002:a05:6102:6045:b0:7cc:33c9:b3d2 with SMTP id ada2fe7eead31-7d7397bd06emr23340932137.25.1796317484703;
        Thu, 03 Dec 2026 09:04:44 -0800 (PST)
Received: from uffe-tuxpro14.. (h-178-174-189-39.A498.priv.bahnhof.se. [178.174.189.39])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6bcbbfa4343sm32133a12.6.2026.12.03.09.04.41
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 03 Dec 2026 09:04:43 -0800 (PST)
From: Ulf Hansson <ulf.hansson@oss.qualcomm.com>
To: Danilo Krummrich <dakr@kernel.org>, Johan Hovold <johan@kernel.org>,
        Saravana Kannan <saravanak@kernel.org>,
        "Rafael J . Wysocki" <rafael@kernel.org>,
        Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
        driver-core@lists.linux.dev
Cc: Geert Uytterhoeven <geert@kernel.org>,
        Ulf Hansson <ulf.hansson@oss.qualcomm.com>, linux-pm@vger.kernel.org,
        linux-arm-kernel@lists.infradead.org, linux-kernel@vger.kernel.org
Subject: [PATCH] driver core: fw_devlink: Print supplier's OF node for a pending sync_state
Date: Thu,  3 Dec 2026 18:04:35 +0100
Message-ID: <20261203170435.483894-1-ulf.hansson@oss.qualcomm.com>
X-Mailer: git-send-email 2.43.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Proofpoint-ORIG-GUID: TxCl-XGz0tgHm4W4kMza1gLaUGKynYCD
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAzMDA2NyBTYWx0ZWRfX/Gr76Z0toDzw
 S/QxApM8kRYyZgDIsDCC6s8vlPijP2+y4VLaJh15hK7xFN4Rpr5xtNn9d9vA7luaQJV7+o63GG3
 h/YcojouMAlBIkct+81CeJQ0oF93vE/mVfKjiGrm/g4dBSxK+INNpQK0l9vVtehjuJIpr2Klb7h
 YaAZlqRzkgEMpAnrvlYaf1TeMYAxpqA/SuVkKP1tgxsff6c51eBNk5sY43Rn+8GGjUIyySLOx3F
 FYlRLBLwmv8ns6ZiCKBXw0Vki0gnFlMjA7WZ197Uo+G2v+Y/WjM1HZ5vqER98vdGQvcilCFBUoQ
 XH8x8NJwxskbJEPwdagDFbMPwC5Sm8mDJUQV6AHpN5hcK37ygtIfF2NQ4/DCTXPo6AQullMlzom
 CDaKN9cZNZvkLqadLmW7V4CzPGrXqhJaSHTlT0HSo1M2IQT14M5PmVjhNiCfQ4gdV1ht5WaO/ax
 tEoPdX2mjfVkviugdqg==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAzMDA2NyBTYWx0ZWRfX1QH+fx9ghVRN
 IBsDTBhT1htyvbCVmPyDrko4Luc54AqGRMpmzrCiFCt9RjXnZXA7zvSGZ7wECdn+cU335R/mcUE
 +qsk0mdAKibBxiXHLKLeg6Q0LQ2ZmGI=
X-Proofpoint-GUID: TxCl-XGz0tgHm4W4kMza1gLaUGKynYCD
X-Authority-Analysis: v=2.4 cv=Za+IpcVA c=1 sm=1 tr=0 ts=6b11a12e cx=c_pps
 a=R6oCqFB+Yf/t2GF8e0/dFg==:117 a=h7aNHqOhPKB91FvYUefsSA==:17
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=YMgV9FUhrdKAYTUUvYB2:22 a=EUspDBNiAAAA:8
 a=BbXBxWs0C9zC-EYhXv4A:9 a=TD8TdBvy0hsOASGTdmB-:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-03_04,2026-12-03_04,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 phishscore=0 spamscore=0 bulkscore=0 clxscore=1015
 impostorscore=0 priorityscore=1501 lowpriorityscore=0 malwarescore=0
 adultscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2611040001
 definitions=main-2612030067
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261203_090447_015269_F6B58239 
X-CRM114-Status: GOOD (  16.07  )
X-Spam-Score: -2.8 (--)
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
X-Spam-Status: No, score=-18.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

The current message that is printed when a supplier is waiting for a
pending consumer may in some cases be misleading. More precisely, when a
supplier represents multiple providers that share the same OF node, one
expects that it's the provider's device name that is printed, rather than
the supplier's device name.

Unfortunately fixing this accordingly isn't straightforward, as we don't
have access to the provider's device at this point. Instead, let's improve
the situation by printing the name and the unit address for the supplier's
OF node, as it's a better indication for where the consumer belongs to.

Signed-off-by: Ulf Hansson <ulf.hansson@oss.qualcomm.com>
---
 drivers/base/core.c | 8 ++++++--
 1 file changed, 6 insertions(+), 2 deletions(-)

diff --git a/drivers/base/core.c b/drivers/base/core.c
index 44f79f427b6b..4737a6b2de86 100644
--- a/drivers/base/core.c
+++ b/drivers/base/core.c
@@ -1856,8 +1856,12 @@ static int fw_devlink_dev_sync_state(struct device *dev, void *data)
 		return 0;
 
 	if (fw_devlink_sync_state == FW_DEVLINK_SYNC_STATE_STRICT) {
-		dev_info(sup, "sync_state() pending due to %s\n",
-			 dev_name(link->consumer));
+		if (sup->of_node)
+			pr_info("%pOFP: sync_state() pending due to %s\n",
+				sup->of_node, dev_name(link->consumer));
+		else
+			dev_info(sup, "sync_state() pending due to %s\n",
+				 dev_name(link->consumer));
 		return 0;
 	}
 
-- 
2.43.0


