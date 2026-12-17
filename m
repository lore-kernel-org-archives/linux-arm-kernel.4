Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DE34C606A31D
	for <linux-arm-kernel@archiver.kernel.org>; Thu, 17 Dec 2026 14:38:55 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=ACRAVvdz;
	dkim=pass (2048-bit key, unprotected) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=NPcBak/w;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=JTimq4eJ
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-Id:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=BZeI/vAd6dsUbE8VsP1F5D0r9sDLLb4JxBkB95BK5+g=; b=ACRAVvdzMN8ViB
	nZ3DfCuLsTigjwk1AY1KY4z5hoLKqS5mSBWDAbzw/CMxPlkpC8BQ/OZp6uQ8IHy8z8uJryK8t4VsO
	gEXX3l2Cv3aeQJIIeDzb+qg0tpCkJUmmLUA31iloQEcuz8tzhhFqvb1LauQ1Lq8zHu+9JySLn3T4a
	Apb4xYQDxK8nl9xJgIEqSTKKxkPiCgDJ5SYXvSl1b/hahMhgs0lw7dpPwhHk+1ZhLxMCvxfOAuQRy
	VqQmyoNEpiAfIW7ybGq8/mpI2Surn2xLjLDVa3VAcG+zMa8z+RbdGCiYgefx+EjN5yUL04L1M2TRI
	Or++dLFNTZC9DxDKRHGg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeCd5-0000000H5s4-1Aim;
	Thu, 17 Dec 2026 14:38:47 +0000
Received: from mx0b-0031df01.pphosted.com ([205.220.180.131])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeCcY-0000000H5aT-3j5p
	for linux-arm-kernel@lists.infradead.org;
	Thu, 17 Dec 2026 14:38:17 +0000
Received: from pps.filterd (m0279868.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BHBQd123463517
	for <linux-arm-kernel@lists.infradead.org>; Thu, 17 Dec 2026 14:38:14 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:date:from:in-reply-to:message-id
	:mime-version:references:subject:to; s=qcppdkim1; bh=BZeI/vAd6ds
	UbE8VsP1F5D0r9sDLLb4JxBkB95BK5+g=; b=NPcBak/wl3VL8vcdyQ72ZaTQfHS
	CFuiTEpbf10NrJEzk9nkkjDR9abMItnM9C2IE5/LFsMsski4X/2HmSWd990+/k2i
	APFSErjrMSWEN4wYo1yrwADyi84MpwFiqBADJzuVpzkGWHg6xTPSBZ9PeYS0m3IP
	/5gmUCmZj/eHnfvGQjsacZ4ZTjUG6Ph+NONoZNIDXyatcbJAoLSsbA6WWzkF1bLC
	XY/GRi2H41r+w3F8arQ3k6Kn5aFNFz7bUM/4JEM1d5Ehx68RqwBj3iE5+K2SBJ1v
	/Q689UZFozG59qsOcCwp9g8eyssOXUwZEGJ1LeU4heM43VhbRl7jOWvMeMQ==
Received: from mail-dl1-f70.google.com (mail-dl1-f70.google.com [74.125.82.70])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jm7hgjjmf-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-kernel@lists.infradead.org>; Thu, 17 Dec 2026 14:38:13 +0000 (GMT)
Received: by mail-dl1-f70.google.com with SMTP id a92af1059eb24-1383723dfddso988227c88.0
        for <linux-arm-kernel@lists.infradead.org>; Thu, 17 Dec 2026 06:38:13 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797518293; x=1798123093; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=BZeI/vAd6dsUbE8VsP1F5D0r9sDLLb4JxBkB95BK5+g=;
        b=JTimq4eJvE79UJ1e53bkQH7rJzCYYWb7uhIQd57NvLRKugXCStoGMXaZBKS3jsjeSL
         E9GgcA8uohOJYwIiv9R9UIAGiHJYjdgJnfQ8fbzQMnaZPXGSN9B1wvEV45K0AqbT+Ai6
         /JvDPCXIl4T8jL1Q47g0w2S7P8mG7Xdx18tQJqbCmyT1b9c2tTixI++C/7aW/fbtqwgD
         0kix9u7afsblWDh/ykBb49h3cdlDlBUNqqZA6QG15n4dpZqmeag/HKhQyFOjokMfa/Ev
         c/ZAoF5RqvFzimT3cgk5HsY0+3554Y4TOH1Jjgd2r6sXxvDaNktBwCFnFfu3m5yZAPGV
         tUCg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797518293; x=1798123093;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=BZeI/vAd6dsUbE8VsP1F5D0r9sDLLb4JxBkB95BK5+g=;
        b=CD3vBbDlcokEo1M/0vCKUGUspzDeHs3ecoJZmpTn2quy8RWH0dm/YW2gSALjZtPtmW
         lOa2wpl5bejb1H3JtkfxZ3CZJ9u1F6UT+S6xBtu2FSLIlS9KoP7iMRKApUiSYR19eWjt
         8IPU3k7DQcG/+YvSM6fBeKylMutI4sGQlSkd5vH5FKq4FIGLcXkQHQKaY0BkgKsx3K6Z
         Msx4wc7C4SBzBBoxBJ0o5IPEOjdmzNBYKEThTt9+ry4egTD3L2Yl3WuaT9aVjlcKvjpi
         qscZZ6/9Sny12qQUIZ5h1cdgdMarBjzBrHu5oDR3blA5ytptY71jVSZwYmemK4FgUUB/
         VaRw==
X-Forwarded-Encrypted: i=1; AL+hErENZ/8uyO/XoxRY9QtSk7FOdLA2UHsZl2kDPso50+h6fQL+sMdWt/cNLTsKPsaEItJmZ0PjZpP5C1EJ25gpva8t@lists.infradead.org
X-Gm-Message-State: AB4q+uGhCyIyokv6SvbTvefLTByZkNeDxVMeaFsWeWp9IYsZxVjNSRrr
	KfWZ0NN0OoKJ1i7UdXqGhkoax464N6I67wuS8PjBiBahdhAxUv9mzROZ+6cFNbJIEQ9tWDeiBje
	M5WVc2w4cCZRZLojxmIMR5W/tk8VrAw1pkXu/QtfZmLILCvsqa37Mi6fRNzz5D80gITQ7Ds5xPT
	0F1Q==
X-Gm-Gg: AZFdTZdveyC5TItZCUP2J4e++Bj0bolFAl69+liZw8uhm1epR7R/LM44QElSHyyTvho
	OK2G5VTpCzIzvc8PXk0MoqYeeeR9egHPmpMjwwmf1i/2zwT1oGP/OEDv3MwYZ8X7GJiKmTDbP3p
	CPNGjv1kYJ/KwSREb8mSfN92Pr6CxfG8NK2Hgm1BzIdseulUcu5Go+plII8tnJoMY/nPzGe/Md2
	/8N5uy0lpEB/MIoFm8nfuT6buboN09OB7myK5FsRYqU1W5JF8uukE3htW8HplXga52xezMsVVNV
	0i9sVq1UJXV5V901Sfc6a5yeyMovmgu6FjtfDRBuoF1Nkw4DJDpsJhoTZXCppusw7iwpiOsGMyO
	hjE8/369oiI7/1kzXk3yqHf5dM6dVIaa90K58/FXRL2CdNcuMAJ8rV0CKhStsEBZ9wvGtvcUgZE
	yv1Gto3OZjwy/gfaxgbKNDXERnnxm+ToA9e2I=
X-Received: by 2002:a05:7023:c9d2:20b0:1b6:1da2:c7b2 with SMTP id a92af1059eb24-1bc0bc41ec5mr1817109c88.30.1797518292730;
        Thu, 17 Dec 2026 06:38:12 -0800 (PST)
X-Received: by 2002:a05:7023:c9d2:20b0:1b6:1da2:c7b2 with SMTP id a92af1059eb24-1bc0bc41ec5mr1817084c88.30.1797518292102;
        Thu, 17 Dec 2026 06:38:12 -0800 (PST)
Received: from hu-jinlmao-lv.qualcomm.com (Global_NAT1.qualcomm.com. [129.46.96.20])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b7841be541sm18094635c88.10.2026.12.17.06.38.11
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 06:38:11 -0800 (PST)
From: Jinlong Mao <jinlong.mao@oss.qualcomm.com>
To: Suzuki K Poulose <suzuki.poulose@arm.com>, Mike Leach <mike.leach@arm.com>,
        James Clark <james.clark@linaro.org>, Leo Yan <leo.yan@arm.com>,
        Alexander Shishkin <alexander.shishkin@linux.intel.com>,
        coresight@lists.linaro.org, linux-arm-kernel@lists.infradead.org,
        linux-kernel@vger.kernel.org
Cc: Yingchao Deng <yingchao.deng@oss.qualcomm.com>,
        tingwei.zhang@oss.qualcomm.com, jie.gan@oss.qualcomm.com,
        jinlong.mao@oss.qualcomm.com
Subject: [PATCH v11 5/5] coresight: cti: document banked and missing base CTI sysfs registers
Date: Thu, 17 Dec 2026 06:37:57 -0800
Message-Id: <20261217143757.1367045-6-jinlong.mao@oss.qualcomm.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20261217143757.1367045-1-jinlong.mao@oss.qualcomm.com>
References: <20261217143757.1367045-1-jinlong.mao@oss.qualcomm.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Proofpoint-GUID: ZqM35O_xRXxeQsutXTsLFhtdShvd1yz4
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE3MDA1OCBTYWx0ZWRfXyz7lylFZlopk
 LeBKXmXatNAvyL3RFsocSDPqMA5+6bUw765dgmGnGegmD5YyQkvkV2AsUNKOlNWmKn8hPVZpzQ9
 1udjgTfd1P5AXvEIj6Peb2jSajf/HcvQpTQNHDVsqaTkjDpc8ptbGQOHegUMT9RfLySLh46HTHx
 3atqL66J2GjTIJYdcjptFq1b1eKrzCUXaCYWnZ/qNCwb3aCHgIrD/E/1Tmqe9UpgqhFSacPRSl+
 eR1SCjLPpH7Ph6nL3v0FkXQhfJNfrcC5R8dtAdQhhsNyXnFDoA4vCkxSrwXL61Ae8+2JH0JFe7K
 OhLu2qJWLlp73FfA5JrlPT2iNJz7+GqlbS2YjVR+0XrYeK+jrC63oxwTvRc2uVE5tuTQbggBb5K
 Ht50akzQiQuWaPNdZkT3FECfdW96QcWdA90Zj6rPKV1ZCYKe1u4tNTG8GPWAI4pPeQZyp3FtZ5s
 pDoX6dkO9dud6MaN3Ew==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE3MDA1OCBTYWx0ZWRfX+gC8iNnbJZ0t
 ZJFiZUFVuxR9G8oOUmv5xQ7emp0DtwN4w1dvySGetnhMdprfGuT5tYON/EoaamridSegnyQ0bA+
 uBNSAzx3l3esZrKwg7w/iru12GQMrXY=
X-Authority-Analysis: v=2.4 cv=LdmpeTfi c=1 sm=1 tr=0 ts=6b23f3d5 cx=c_pps
 a=SvEPeNj+VMjHSW//kvnxuw==:117 a=ouPCqIW2jiPt+lZRy3xVPw==:17
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=ZpdpYltYx_vBUK5n70dp:22 a=EUspDBNiAAAA:8
 a=7CQSdrXTAAAA:8 a=KKAkSRfTAAAA:8 a=ZlVeDcQYEk3IPcOgC64A:9
 a=Kq8ClHjjuc5pcCNDwlU0:22 a=a-qgeE7W1pNrGK8U0ZQC:22 a=cvBusfyB2V15izCimMoJ:22
X-Proofpoint-ORIG-GUID: ZqM35O_xRXxeQsutXTsLFhtdShvd1yz4
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-17_04,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 lowpriorityscore=0 adultscore=0 priorityscore=1501 clxscore=1015 phishscore=0
 spamscore=0 bulkscore=0 malwarescore=0 suspectscore=0 impostorscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612170058
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261217_063816_555932_263CF927 
X-CRM114-Status: GOOD (  10.76  )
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
X-Spam-Status: No, score=-20.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Yingchao Deng <yingchao.deng@oss.qualcomm.com>

Document the new sysfs entries triginstatus[1-3], trigoutstatus[1-3],
ittrigin[1-3], ittrigout[1-3], ittrigoutack[1-3] and ittriginack[1-3]
in the coresight-cti ABI documentation.

Also document the previously undocumented base integration test
registers itctrl, itchin, itchinack, ittrigin, ittriginack, itchout,
itchoutack, ittrigout and ittrigoutack, which were introduced in
kernel version 5.7.

Reviewed-by: Mike Leach <mike.leach@arm.com>
Signed-off-by: Yingchao Deng <yingchao.deng@oss.qualcomm.com>
Signed-off-by: Mao Jinlong <jinlong.mao@oss.qualcomm.com>
---
 .../testing/sysfs-bus-coresight-devices-cti   | 90 +++++++++++++++++++
 1 file changed, 90 insertions(+)

diff --git a/Documentation/ABI/testing/sysfs-bus-coresight-devices-cti b/Documentation/ABI/testing/sysfs-bus-coresight-devices-cti
index a2aef7f5a6d7..a8c99928b518 100644
--- a/Documentation/ABI/testing/sysfs-bus-coresight-devices-cti
+++ b/Documentation/ABI/testing/sysfs-bus-coresight-devices-cti
@@ -128,12 +128,102 @@ KernelVersion:	5.7
 Contact:	Mike Leach or Mathieu Poirier
 Description:	(Read) read current status of input trigger signals
 
+What:		/sys/bus/coresight/devices/<cti-name>/regs/triginstatus[1-3]
+Date:		December 2026
+KernelVersion:	7.6
+Contact:	Jinlong Mao <jinlong.mao@oss.qualcomm.com>
+Description:	(Read) read current status of QCOM extended input trigger signals.
+
 What:		/sys/bus/coresight/devices/<cti-name>/regs/trigoutstatus
 Date:		March 2020
 KernelVersion:	5.7
 Contact:	Mike Leach or Mathieu Poirier
 Description:	(Read) read current status of output trigger signals.
 
+What:		/sys/bus/coresight/devices/<cti-name>/regs/trigoutstatus[1-3]
+Date:		December 2026
+KernelVersion:	7.6
+Contact:	Jinlong Mao <jinlong.mao@oss.qualcomm.com>
+Description:	(Read) read current status of QCOM extended output trigger signals.
+
+What:		/sys/bus/coresight/devices/<cti-name>/regs/itctrl
+Date:		March 2020
+KernelVersion:	5.7
+Contact:	coresight@lists.linaro.org
+Description:	(RW) Control integration mode.
+
+What:		/sys/bus/coresight/devices/<cti-name>/regs/itchin
+Date:		March 2020
+KernelVersion:	5.7
+Contact:	coresight@lists.linaro.org
+Description:	(Read) Read the values of the CTCHIN inputs.
+
+What:		/sys/bus/coresight/devices/<cti-name>/regs/itchinack
+Date:		March 2020
+KernelVersion:	5.7
+Contact:	coresight@lists.linaro.org
+Description:	(Write) Write the value of the CTCHINACK input.
+
+What:		/sys/bus/coresight/devices/<cti-name>/regs/ittrigin
+Date:		March 2020
+KernelVersion:	5.7
+Contact:	coresight@lists.linaro.org
+Description:	(Read) Read the values of the CTTRIGIN inputs.
+
+What:		/sys/bus/coresight/devices/<cti-name>/regs/ittrigin[1-3]
+Date:		December 2026
+KernelVersion:	7.6
+Contact:	Jinlong Mao <jinlong.mao@oss.qualcomm.com>
+Description:	(Read) Read the values of the QCOM extended CTTRIGIN inputs.
+
+What:		/sys/bus/coresight/devices/<cti-name>/regs/ittriginack
+Date:		March 2020
+KernelVersion:	5.7
+Contact:	coresight@lists.linaro.org
+Description:	(Write) Write the value of the CTTRIGINACK input.
+
+What:		/sys/bus/coresight/devices/<cti-name>/regs/ittriginack[1-3]
+Date:		December 2026
+KernelVersion:	7.6
+Contact:	Jinlong Mao <jinlong.mao@oss.qualcomm.com>
+Description:	(Write) Write the value of the QCOM extended CTTRIGINACK input.
+
+What:		/sys/bus/coresight/devices/<cti-name>/regs/itchout
+Date:		March 2020
+KernelVersion:	5.7
+Contact:	coresight@lists.linaro.org
+Description:	(RW) Read or write the value of the CTCHOUT outputs.
+
+What:		/sys/bus/coresight/devices/<cti-name>/regs/itchoutack
+Date:		March 2020
+KernelVersion:	5.7
+Contact:	coresight@lists.linaro.org
+Description:	(Read) Read the value of the CTCHOUTACK input.
+
+What:		/sys/bus/coresight/devices/<cti-name>/regs/ittrigout
+Date:		March 2020
+KernelVersion:	5.7
+Contact:	coresight@lists.linaro.org
+Description:	(RW) Read or write the value of the CTTRIGOUT outputs.
+
+What:		/sys/bus/coresight/devices/<cti-name>/regs/ittrigout[1-3]
+Date:		December 2026
+KernelVersion:	7.6
+Contact:	Jinlong Mao <jinlong.mao@oss.qualcomm.com>
+Description:	(RW) Read or write the value of the QCOM extended CTTRIGOUT outputs.
+
+What:		/sys/bus/coresight/devices/<cti-name>/regs/ittrigoutack
+Date:		March 2020
+KernelVersion:	5.7
+Contact:	coresight@lists.linaro.org
+Description:	(Read) Read the value of the CTTRIGOUTACK input.
+
+What:		/sys/bus/coresight/devices/<cti-name>/regs/ittrigoutack[1-3]
+Date:		December 2026
+KernelVersion:	7.6
+Contact:	Jinlong Mao <jinlong.mao@oss.qualcomm.com>
+Description:	(Read) Read the value of the QCOM extended CTTRIGOUTACK input.
+
 What:		/sys/bus/coresight/devices/<cti-name>/channels/trigin_attach
 Date:		March 2020
 KernelVersion:	5.7
-- 
2.43.0


