Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B7D36606A329
	for <linux-arm-kernel@archiver.kernel.org>; Mon, 30 Nov 2026 09:23:01 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=U23CCTlK;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=NMFxwuJc;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=FqhkOXgM
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Cc:To:
	Content-Transfer-Encoding:Content-Type:MIME-Version:Message-Id:Date:Subject:
	From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=UsxVGFs8bkUwPWOAhPaVZ84aJ9vCLQCxVMq6IZh4EuI=; b=U23CCTlKvx3d8PV9bhgLgQ/yhK
	isikp79fszVbqp4kw92j6GAr3p7jJqkgtjk/8rkfxiez5yapC/MZYhXDzUjWyG07WXb2qlORYUwkB
	U7JjW5tTuNrfGL+sDAXO8ZFXNQADVvrALUpxEfkJW3h7mNd7VaDPVWEeYLaJH5SvIUVOQQad9k41Y
	2ROUPJoE4NAjIfBunoA+cWlPxQtfBiMyUcKOng8JhG0RX6ewoKiN3ep8lTSRfaJGFiCoXpwEhyTuA
	9OVBc8O7qG8cKKNnEOKZntuKywD1Xrdlbu5IZOEkmvfuJQ80B/bBCGj6yp+U0upXSYe/qFUix/so0
	VQ+1yo5Q==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xXxay-00000003v68-3eMp;
	Mon, 30 Nov 2026 09:22:48 +0000
Received: from mx0a-0031df01.pphosted.com ([205.220.168.131])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xXxav-00000003v5f-0ihb
	for linux-arm-kernel@lists.infradead.org;
	Mon, 30 Nov 2026 09:22:47 +0000
Received: from pps.filterd (m0279866.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6AU5GhiU787195
	for <linux-arm-kernel@lists.infradead.org>; Mon, 30 Nov 2026 09:22:44 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:message-id
	:mime-version:subject:to; s=qcppdkim1; bh=UsxVGFs8bkUwPWOAhPaVZ8
	4aJ9vCLQCxVMq6IZh4EuI=; b=NMFxwuJc2UXkg7UayuRBc7k4GgiaqMfR6Y57kn
	ofoZBIQffOj/gBj+gPfP9ypwLQN+oEMZMspJ8WiAZLeqR2PzwDsaQ48XasmNpLR5
	Na2/a9jkvrtjXG2gDO8ymz1etGNqiMBZYnEy6QSxNy6lEE6CuGrU7SEOW7e2q7nj
	8B9+aA/3MytjyRYpJpSLeuXuw4ZBrKVGq/j1KfJtWVFTj8Oxjd1c9bxrMGMUouoL
	QU2T/y2SF86s3CHaHVTLWg6QXsM1TnB3308f6ZoLUdt58BiuDoo9vJbuX0HHIY9n
	1rySjhWqHpD+r3gaGuC5Nr3rSvVudq3c4mdwNv60/l7wDHdQ==
Received: from mail-pl1-f198.google.com (mail-pl1-f198.google.com [209.85.214.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4j7r89dg2s-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-kernel@lists.infradead.org>; Mon, 30 Nov 2026 09:22:44 +0000 (GMT)
Received: by mail-pl1-f198.google.com with SMTP id d9443c01a7336-2f0a5868265so67874005ad.1
        for <linux-arm-kernel@lists.infradead.org>; Mon, 30 Nov 2026 01:22:44 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796030564; x=1796635364; darn=lists.infradead.org;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=UsxVGFs8bkUwPWOAhPaVZ84aJ9vCLQCxVMq6IZh4EuI=;
        b=FqhkOXgM3mulWA64+/vJLKRAY6qQRuDsna1HBT5qg1jt8EpwF+Ya8LD+wqPu2uMogE
         eR1huZkzYI8BOAW5lzTS35GZ5F5zVm85lSXTEStT6XZP2nv9rlASXyhdIJRtzLhb0cSp
         hVOaB+orO1FOW6rZ3zAh1pZdslh5LhlnOF/L35iCxr/auub2cYQjZCueekp8H1Yz1rEg
         0AB0SOdfhOnd44+HEElJ86I2qjKdLs7bGI0uzcU523KsuI+8GYTkn6bgcMEEhqWPPmBB
         n3Z8luT0ixq2TJZa/gL4e+FdFNpY43k99OK1O7Df/ejpcAuH1LcBP8ALfap8F0ueD9uO
         pr1Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796030564; x=1796635364;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=UsxVGFs8bkUwPWOAhPaVZ84aJ9vCLQCxVMq6IZh4EuI=;
        b=Bxwy3jeEwDz2SvZgMJ2E649oDuXlRF5wVD3wksw91/Nux5cGIaDPIgsNHduWfyNmsM
         M+8mVyQXWG3VZ3Nme4Ky3OQZ+4Tj4bRgG/WkzSV07/3PqFmgs5X9wef8Imt0dqdaLEtr
         dtmRSWDFjhN1ZnzOKMGiSJ+xxs+0kn8u3tVZoiuIoGCxAy74InynWYXDRSM20acEmSZE
         M5s7+XSqSCDGhnMZ9wfiKrX6Gz2lSneX0HD+281rGmkQwIWJbMEoCUQAcODWpnvrKX5J
         FD/06IfszrZfoc44IJlJ/x7hwJuYNdl5XreF5WgVscljBPc7LpHgWScvf6bs6FYdoQ9G
         yS5w==
X-Forwarded-Encrypted: i=1; AL+hErEpGyumJKhKV7zFbIMncFUWWiFOCuDi+glTXZ5db41ZQiYGM67KOb/JWaddbYepN5X5BH8vtRFDPnyXVxWTGzw2@lists.infradead.org
X-Gm-Message-State: APuU4Z++FN9ZmI19FlqSOIYT1hMWxIYoxS2qiTT8mRQ6zaxsmGEjQRAa
	e9lsaLextjPxs5rmQzA7gW6b6BJutH/+X6rvym+3owHC4hLLkJ/xdZ0XGLlu5yaFrfgq+PAt1zg
	zn+Xx0ysMgDdJfg4y87lD1+uNuwxcEZHkXwD/fH0z1hBFzzPYkFFKRpYZ6pgsA2Qp2mWzdx5j0i
	GQxQ==
X-Gm-Gg: AZFdTZdzPwCosSGo0HfBq1ndjyY67sa9kaJdyuD7w+rQnqgttKhd/qiUa02sy7k6uSx
	RD10vFa7+pZfI563d6HfxlD4he1QnwpLSvhDn6zdmJzETM7Uyv0ZlvbFSjT3BOvNCjuKCn3b2BR
	/pzcbja0YPwhemLwVim4YRLoA31/AEphn2wzIaYvPXsBoXs9TaOvpiFQ6M5TXUMuQ58uljIrb67
	C3Zm9ZV4OgXcEC7kY6jna5NQOenrffAjBa1vj4J/Wb3RM9AU31Pl2O9jTWeIxb3KdZCZaotdiws
	AMaTVPcMKGcD+hwyB3m3lZkT+IUNwdkza3SRjupAwx2h4RIB4kDiPDVbPa0iC3yh9njI0OJO3eQ
	3D/4NJDniNhjvAXLTtS/LE77smqDy8jcxMADFU/Qtz+7o58Yb2BwDe8VSp/ZSF1Td0cOPDJNhkm
	FobEkemVwuNQLzb3nZQ02eiDHpVi/ph8pGdRY=
X-Received: by 2002:a17:903:298c:b0:2ed:42d5:e682 with SMTP id d9443c01a7336-2f03f21d8f7mr310487385ad.41.1796030563991;
        Mon, 30 Nov 2026 01:22:43 -0800 (PST)
X-Received: by 2002:a17:903:298c:b0:2ed:42d5:e682 with SMTP id d9443c01a7336-2f03f21d8f7mr310487085ad.41.1796030563545;
        Mon, 30 Nov 2026 01:22:43 -0800 (PST)
Received: from jiegan-gv.ap.qualcomm.com (tpe-colo-wan-fw-bordernet.qualcomm.com. [103.229.16.4])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f03f1215d7sm158205475ad.65.2026.11.30.01.22.40
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 30 Nov 2026 01:22:43 -0800 (PST)
From: Jie Gan <jie.gan@oss.qualcomm.com>
Subject: [PATCH 0/2] Fix TMC resource leak issues
Date: Mon, 30 Nov 2026 17:22:24 +0800
Message-Id: <20261130-fix-tmc-issues-v1-0-fb0893a65bea@oss.qualcomm.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-B4-Tracking: v=1; b=H4sIAFFADWsC/x2MMQqAMAwAv1IyG2hacPAr4lBqqhms0qgIxb9bH
 A/uroJyEVYYTIXCt6jsuQF1BuIa8sIoc2Nw1vVE3mKSB88toqherGjJc/KBiIOFFh2Fm/EPx+l
 9P6BTcuhgAAAA
To: Suzuki K Poulose <suzuki.poulose@arm.com>, Mike Leach <mike.leach@arm.com>,
        James Clark <james.clark@linaro.org>, Leo Yan <leo.yan@arm.com>,
        Alexander Shishkin <alexander.shishkin@linux.intel.com>,
        Tanmay Jagdale <tanmay@marvell.com>,
        Anil Kumar Reddy <areddy3@marvell.com>,
        Linu Cherian <lcherian@marvell.com>,
        Tingwei Zhang <tingwei.zhang@oss.qualcomm.com>
Cc: coresight@lists.linaro.org, linux-arm-kernel@lists.infradead.org,
        Jie Gan <jie.gan@oss.qualcomm.com>, Sashiko <sashiko-bot@kernel.org>
X-Mailer: b4 0.14.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796030559; l=632;
 i=jie.gan@oss.qualcomm.com; s=20250909; h=from:subject:message-id;
 bh=ThsrgnrYiJcNw/JflNDH1bV1M2sVWFv85+QV9NcsZ4E=;
 b=Zw7kKvDwps1F6qLPwDWT4u+0ayZhavvM4sko3Svp61+4QGVyuVIvO5gmTncXRRfTbfOuIp8v8
 aFjaM6mV5cxBp+wNChBk6IMhh06KFNADFrrIERqJMCY9M6L9DaRZQAU
X-Developer-Key: i=jie.gan@oss.qualcomm.com; a=ed25519;
 pk=3LxxUZRPCNkvPDlWOvXfJNqNO4SfGdy3eghMb8puHuk=
X-Proofpoint-ORIG-GUID: KlQYMb5KaiyYdIXqTSpg4pmXeNBL7Wwu
X-Proofpoint-Spam-Info: AW1haW4tMjYxMTMwMDAzNyBTYWx0ZWRfXxxnDQ2YO3Vnv
 22E7ZjgjpVQo/uJaAZh+DxGIVpmW/Y0FUmzwSbunodaMDHwEfmYPBAsO08XP9y5HCWmjDSLWkps
 jvi5kKqOISCT630hAoDYJ4UrKNKYT2I=
X-Authority-Analysis: v=2.4 cv=Eedd0/mC c=1 sm=1 tr=0 ts=6b0d4064 cx=c_pps
 a=MTSHoo12Qbhz2p7MsH1ifg==:117 a=nuhDOHQX5FNHPW3J6Bj6AA==:17
 a=IkcTkHD0fZMA:10 a=zJRp6_cAMcgA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=YMgV9FUhrdKAYTUUvYB2:22
 a=c92rfblmAAAA:8 a=EUspDBNiAAAA:8 a=7u83iMqovnTJGYDM9rcA:9 a=QEXdDO2ut3YA:10
 a=GvdueXVYPmCkWapjIL-Q:22 a=GvGzcOZaWPEFPQC_NcjD:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMTMwMDAzNyBTYWx0ZWRfX28/TsDnakdqE
 kTiOUmNGSbtHN9e0h/U+Y5ahzsjstNFuR1cTihrwtal51KAIiGlsiH7Ss0Raf2O9HBSAKn4PN7V
 zbpppKeoEFeSP+U6CcNhpQkY88eMNU4OFlTohapH4aOSI3fWiuDW6aUOtehI88mQZThbhTVdHeA
 t02N8y5SF6rVhwvLjut/SfIg+V9Sfp6rM6oOwuphZ7SrXbE+vtsF0PGsXqzo77cC/x468RHTNeQ
 Umdw8y/sKqfYTOUQDEbq0U0PCFPKnUzDsbT7/4X+hjjVTTbbsLwJKK/rZ1yrgF93qOemewS8kkN
 DlBX6bLZ2BeQvvUaTKYtBimPLa3WZIA6Y5vW384wOWyqtB1dCAoK10upcDiQ4/oasDKXhLILuTe
 VvTdejqH85OjkeOr+JA2wqE7d35wg8ZcMgKsNIm0eo3kHtP9cKrm8p4upuAutEgho9rqjKCtJDF
 FeqrtttDOTdysXLzFfA==
X-Proofpoint-GUID: KlQYMb5KaiyYdIXqTSpg4pmXeNBL7Wwu
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-11-30_02,2026-11-27_03,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 impostorscore=0 bulkscore=0 lowpriorityscore=0
 phishscore=0 clxscore=1015 spamscore=0 suspectscore=0 malwarescore=0
 adultscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2611040001
 definitions=main-2611300037
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261130_012245_861270_5CFB4123 
X-CRM114-Status: UNSURE (   9.87  )
X-CRM114-Notice: Please train this message.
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

Fix the TMC resource leak issues reported by Sashiko:
https://sashiko.dev/#/bug/linux-f23df7b7-bae5-4fa0-96ef-4e83632058e8

Signed-off-by: Jie Gan <jie.gan@oss.qualcomm.com>
---
Jie Gan (2):
      coresight: tmc: register the crash data interface only on probe success
      coresight: tmc: fix the reserved memory mapping leak

 drivers/hwtracing/coresight/coresight-tmc-core.c | 19 ++++++++++---------
 1 file changed, 10 insertions(+), 9 deletions(-)
---
base-commit: e5aad2bdbbee783611d32599f89cea3f12f9593d
change-id: 20261130-fix-tmc-issues-013ef3a11ea0

Best regards,
-- 
Jie Gan <jie.gan@oss.qualcomm.com>


