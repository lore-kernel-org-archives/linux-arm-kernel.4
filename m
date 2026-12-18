Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 214DD606A333
	for <linux-arm-kernel@archiver.kernel.org>; Fri, 18 Dec 2026 14:06:07 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=YuhXKRO5;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=LtvQviQQ;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=c1GHbmyk
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Cc:To:In-Reply-To:References
	:Message-Id:Content-Transfer-Encoding:Content-Type:MIME-Version:Subject:Date:
	From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=ygna9i6jXEq07ccA8jCdlSKc2MTKQZ8ogla4ABVx3zg=; b=YuhXKRO5D/ARqy
	1bP+dd435lC2eL0V5FJ6InKDEYxNjaTyh7OAW8DQfzJnLSKO1vNmObgvV3wKht3EoiVjYDJbsBehk
	EkMx+JSlZ2rb6+XvKIGBKDfdvJ6mST3V91cfnEydNDc5iOqoRRayXaI5xVztyjsF/t4IABB92wm0d
	iOc5cG0G5WlueZjYWiThKG7zfmrueN+hbzvmmExn8B3CVywJkiMQTzlZMbFYfYZ8LCqGGO2Ri0a1b
	zBzVVyiTYVktIzx/qmIGgEWL+cLDatX+c58uENFNO584iEsDgIwcT5Dn1zuY8Hg5XLXwrwFIB7NY6
	hRrjm0mZkhYgtuAxCTzg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeYaf-00000002io8-3Cfi;
	Fri, 18 Dec 2026 14:05:45 +0000
Received: from mx0b-0031df01.pphosted.com ([205.220.180.131])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeYaP-00000002iaf-0CIk
	for linux-arm-kernel@lists.infradead.org;
	Fri, 18 Dec 2026 14:05:32 +0000
Received: from pps.filterd (m0279872.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BIBgAeX1084964
	for <linux-arm-kernel@lists.infradead.org>; Fri, 18 Dec 2026 14:05:28 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	ygna9i6jXEq07ccA8jCdlSKc2MTKQZ8ogla4ABVx3zg=; b=LtvQviQQu+cUgzXo
	k5voSsropnqqltNn9Yl7AKrgSaxx8KZOpgkyniS/++lDMRHtmSRbc6nYN+zt7wFx
	cjFYo6VHi5kDJdwzOQFjBvnv6ZW/AkyhzKlQqwCYAVSBOV3Pouz8+qyCe/x7N/L5
	yTO528uu7iSaA3hbul3BIW/flxhfyK6+af+xmn3G5VCva1VJ/40ELfSwmch29sX9
	S4m0boxsvQkyNl/YeyZWtPoJ7wwsddIkwBzUfPcIrnd6LQ7+j9TAD9VGpxXCCVsY
	m3zT7cPJPSYBvWSeGQQRok4dDTB6BjmaSKhT0JYpVf4YE5te/BrWxSUZ0JKo4//8
	PtTxMQ==
Received: from mail-ua1-f71.google.com (mail-ua1-f71.google.com [209.85.222.71])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jmp7hc223-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-kernel@lists.infradead.org>; Fri, 18 Dec 2026 14:05:28 +0000 (GMT)
Received: by mail-ua1-f71.google.com with SMTP id a1e0cc1a2514c-9a18d4e2c18so289470241.1
        for <linux-arm-kernel@lists.infradead.org>; Fri, 18 Dec 2026 06:05:27 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797602727; x=1798207527; darn=lists.infradead.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ygna9i6jXEq07ccA8jCdlSKc2MTKQZ8ogla4ABVx3zg=;
        b=c1GHbmykSICa+kyp644D6Wk9QRILRAeNiOx2zhlr2LAssuQnuvfu3pEN7icVkzlWVg
         Jx6V9xt2ZjLUlOz5lpX/rdT6jGyQJr8zXaIzGZdLQUKkhf8gW522L6PX7zf34zaCCbqR
         tJB0jfyRUWICCva+f8TQsZF/OihhWh2bq6Q+DRy1w4PBn5tWNfkq1EV91XLpSSO+PRpS
         y6z2VRe3ePjan2FB9Y+Gn6F9b28sj52LJY6jQD225Ms0YWfmqtLKbJ9E9WFCHLw8W2LE
         EYjsUbLGUHcrBNHIf03X9jeKPOp6/0vNPsQtw7cR1CSgsk4SCZfZNLZ3/aaBdwlHxoPg
         AApw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797602727; x=1798207527;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=ygna9i6jXEq07ccA8jCdlSKc2MTKQZ8ogla4ABVx3zg=;
        b=PxYu2B1Y6Dn8S8PqlGnPCbUviXRSOYgqmHmdW0+L5Gkg6SrDnFqvy3RCEpudG66UE/
         xHNNORsGANHiOv0N9unJNEOxJRTPrRwg+zzJVoIInzmdz9v7zS8YqcPHVhXEVeIh1MGp
         byVW6FHNCzhvXwiu2J4/GU8uEbipE8jalJeXfojIYwKRj5qIGwqWT0A+LQAVEIJbFxB1
         FGoBYD74ij1VX6b3m8PUJEoU908H7hLOlpkikBwgTO0m1Kh4JlCtTLdVyf8BIQ5xPYcK
         jdUEo8hHj/TYnVF0qr3zXPPkSmjiVDefHoeP4GJ31XO7fR2Svu4EVaChzpoa5EwrneRd
         ut6g==
X-Forwarded-Encrypted: i=1; AL+hErEuQUABxpJP7Fo3H4IWv8rI28YHN9QVQbg/3zu4jRgnDRRc4JYqfkAMNIV6GXnEJU2uNPDtDAW4lfapl9lI+OuJ@lists.infradead.org
X-Gm-Message-State: AB4q+uH2A6eE01oTArkwVPaoLk+3RDdM0GzkRSQQ35TEdaqPv6xj3//B
	6uh7NrbGljed28NdgdWUunb1tWSsSmpClZ0zF1ltAOT427m3MFOvVONTpZ9M7RVeZxANZKPbfrd
	zvdnx+WgVRtPsDsEZvu312jJJ5gAL9s2flEPx0xpAfsCw4x6oTnlzBh/lBCMSyRVcpcawxUMqqe
	hYpw==
X-Gm-Gg: AZFdTZeAnWU7HWFdRxYSL1em/z+NHJZuH8Kg2yf2uAchJeQiC2OUUMRqE98kfzcy13Q
	H3I2H3rXzgzKwMAvtIm0cAQ/OhxPTWQg7RINXwwu1C8TSXyZd08rQKqtX9u5pWnWJ9ERrNXObni
	xlIr8N3zX8J/gT/EX/P3DB7CKTeP0M3ElEYurD7HMMRcPqKDItfa6AwDve8plnuAuF0gDO5DQT6
	GV2JxhAZPVOtCFZwO36+iEYSU50/tqG3qyNNNK68RBSblPfaZrPYCiddYVKQm6fJ9ahHIWqcqRB
	FxlUAiY8MWt3g6U+rrN7d//IFgZTYdwaIkkx2LDK6UGIwnKIMGgv8JMOP8IRFXe5IVaGf9Qtt0C
	tgvTKsVxfHQ8IdAa/YuhK9uu1ayh4nSQx1J+SCQ7xDSl/9FfRK9PIRpw7udhKdiN5bSSBEp02zR
	Kr+kBqKiZO+yFf5YOgWSX2YnqdhpeyXZ7JuBvEXwdkrhgnSGiq75OWyT4KKVF9G9m2QcMNTyUO
X-Received: by 2002:a05:6102:54a2:b0:7c3:2b19:6266 with SMTP id ada2fe7eead31-7dd6c2fc62emr2077720137.22.1797602726610;
        Fri, 18 Dec 2026 06:05:26 -0800 (PST)
X-Received: by 2002:a05:6102:54a2:b0:7c3:2b19:6266 with SMTP id ada2fe7eead31-7dd6c2fc62emr2077619137.22.1797602725662;
        Fri, 18 Dec 2026 06:05:25 -0800 (PST)
Received: from umbar.lan (2001-14ba-a073-af00-264b-feff-fe8b-be8a.rev.dnainternet.fi. [2001:14ba:a073:af00:264b:feff:fe8b:be8a])
        by smtp.gmail.com with ESMTPSA id 38308e7fff4ca-3b9de4a2dffsm20403041fa.20.2026.12.18.06.05.22
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 06:05:22 -0800 (PST)
From: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
Date: Fri, 18 Dec 2026 16:04:50 +0200
Subject: [PATCH 3/8] media: ci: test iris on sm8350-hdk
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261218-media-ci-base-v1-3-61d2f4bc3964@oss.qualcomm.com>
References: <20261218-media-ci-base-v1-0-61d2f4bc3964@oss.qualcomm.com>
In-Reply-To: <20261218-media-ci-base-v1-0-61d2f4bc3964@oss.qualcomm.com>
To: Nicolas Dufresne <nicolas.dufresne@collabora.com>,
        Valentine Burley <valentine.burley@collabora.com>,
        Vikash Garodia <vikash.garodia@oss.qualcomm.com>,
        Dikshita Agarwal <dikshita.agarwal@oss.qualcomm.com>,
        Bryan O'Donoghue <bod@kernel.org>,
        Mauro Carvalho Chehab <mchehab@kernel.org>,
        Hans Verkuil <hverkuil@kernel.org>,
        Stanimir Varbanov <stanimir.varbanov@linaro.org>,
        Heiko Stuebner <heiko@sntech.de>
Cc: Daniel Stone <daniels@collabora.com>, linux-media@vger.kernel.org,
        linux-arm-msm@vger.kernel.org, linux-kernel@vger.kernel.org,
        linux-arm-kernel@lists.infradead.org,
        linux-rockchip@lists.infradead.org
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=26501;
 i=dmitry.baryshkov@oss.qualcomm.com; h=from:subject:message-id;
 bh=d2TFIX6YnVzWsfvsrFWEXrGUzeiXCBW3MXRQ/JR3Dh0=;
 b=kA0DAAoBizyKPgIpKNUByyZiAGslPZajXTV8safxpsghQHCC4wvRAp5MDre2lp2xkb2tZwJXW
 okBMwQAAQoAHRYhBExwhJVcsmNW8LiVf4s8ij4CKSjVBQJrJT2WAAoJEIs8ij4CKSjVw/UIAJEU
 j1wELsGYDmvqAxfBR5cgqvVUsDyOCMAijD/Z8arjHxweGrLe0J8S/KPp5cuyRx7tI2T5C7RtqLf
 VRry5IMVZJONrXiiqH7TQ7zqlz0/K8+8FnnYl7WPUTawqXA2ns0xy/O8hi6giTrSrjZlp/j8ytn
 PINbBd6m+ADIS509HkYiLbAWL5oU+PufbsbEUg5vb9llJP4rsqJVnJbKOah8Iy8v7U3JdTrQtB0
 81zOyXoS5wQ3KcowCkLyys+C682yhWueYQHYXnfFnAOky6xj1ndrvzBNdGtec72X/Eytks5/VKB
 j89HKm9iBExQWxE1dWC4Ayykxf01yKLlBvtRsTY=
X-Developer-Key: i=dmitry.baryshkov@oss.qualcomm.com; a=openpgp;
 fpr=8F88381DD5C873E4AE487DA5199BF1243632046A
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE4MDA1NSBTYWx0ZWRfX1L5dvMBRnDq9
 Z7ORXzsJSJr/celcTV02NpVKW0WwNzuYASPtog+JQMJ+otDibVigmxtlIO1uh+3lnslnOcjrpgy
 lQ1r16Nk/nmuxEi/FHdXIxv6XnBNG8VzohaXOpM6qtcDEl2Qm6gZ9ckqlaZyOpvG6I9/iTGHol8
 QbHpmre+Y/tPABVtceQqhryim2dp+CT63lZB+WFXpxtR0pqGEgqT1zpRSp9uta+zMN/bYwXywAy
 NTlUYBIsM2AMQR9Mqb3aJDczq8SXECBQ53RomHZk2JRK1oVyINvwQusabPoH6RxOODcaT5+Ff+n
 9BoainssIk2QikhQzc/4JTn5rVmWZ0ZDWNb70GhwrOljPzx/cc04KNW9UOBjrVgaYeCnNPHOuur
 AKAcqIyHWbcuzyPHB90ak5SsymnWij6Jyf7B1Pbir3aebEICJ39DHTkZMUSwdV4J4vo59uLUUMJ
 KD7tLyKkhjKa9OhQ2sA==
X-Proofpoint-ORIG-GUID: 4yd9fWGrFDSiayXOpKvPYJW2S9H76NGR
X-Authority-Analysis: v=2.4 cv=VOVIDNPX c=1 sm=1 tr=0 ts=6b253da8 cx=c_pps
 a=KB4UBwrhAZV1kjiGHFQexw==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=yx91gb_oNiZeI1HMLzn7:22 a=EUspDBNiAAAA:8
 a=1DpPwDPRSWlKfl6Tsh4A:9 a=QEXdDO2ut3YA:10 a=o1xkdb1NAhiiM49bd1HK:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE4MDA1NSBTYWx0ZWRfXzzZKwdPHNNvL
 GujhYzRP1G2ZeuvBp9yz984bVnnnlj0KGNtZCXSE8K25Z2IeQmU8Uf0Vhte9oWNPbuH/Rd3mJZ4
 8hLOTbPPuw4E7TVDPBS0kFua3Ag6u/E=
X-Proofpoint-GUID: 4yd9fWGrFDSiayXOpKvPYJW2S9H76NGR
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-18_03,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 spamscore=0 bulkscore=0 suspectscore=0 adultscore=0 priorityscore=1501
 malwarescore=0 lowpriorityscore=0 clxscore=1015 phishscore=0 impostorscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612180055
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261218_060529_852943_109E1D9F 
X-CRM114-Status: GOOD (  18.38  )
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
X-Spam-Status: No, score=-20.1 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

sm8350 has the Gen1 iris core (vpu20 p4), which decodes H.264, HEVC and
VP9. Test it on the sm8350-hdk in the Collabora LAVA farm.

The board's device tree asks for vpu20_p4_sm8350.mbn, which the
gfx-ci/firmware tree lacks, so the iris hook links the linux-firmware
vpu20_p4 image under that name.

The board runs one decode at a time: with two concurrent sessions the
firmware crashes about five times as often.

Signed-off-by: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
---
 drivers/media/ci/arm64.config                      |  16 ++
 drivers/media/ci/build.sh                          |   1 +
 drivers/media/ci/gitlab-ci.yml                     |   1 +
 drivers/media/ci/hooks/qcom-iris.sh                |  19 ++
 drivers/media/ci/suites/fluster-sm8350.toml        |  13 +
 drivers/media/ci/test.yml                          |  26 ++
 .../ci/xfails/qcom-iris-vpu20-p4-sm8350-fails.txt  | 298 +++++++++++++++++++++
 .../ci/xfails/qcom-iris-vpu20-p4-sm8350-flakes.txt |  77 ++++++
 .../ci/xfails/qcom-iris-vpu20-p4-sm8350-skips.txt  |  21 ++
 9 files changed, 472 insertions(+)

diff --git a/drivers/media/ci/arm64.config b/drivers/media/ci/arm64.config
index 6709bd049bee..656212f4dbcf 100644
--- a/drivers/media/ci/arm64.config
+++ b/drivers/media/ci/arm64.config
@@ -4,6 +4,7 @@
 CONFIG_MEDIA_SUPPORT=y
 CONFIG_VIDEO_DEV=y
 CONFIG_V4L2_MEM2MEM_DEV=y
+CONFIG_VIDEO_QCOM_IRIS=y
 
 CONFIG_FW_LOADER_COMPRESS=y
 CONFIG_FW_LOADER_COMPRESS_XZ=y
@@ -12,3 +13,18 @@ CONFIG_PROVE_LOCKING=y
 CONFIG_DEBUG_WW_MUTEX_SLOWPATH=y
 
 CONFIG_CPU_FREQ_DEFAULT_GOV_PERFORMANCE=y
+
+# Qualcomm
+CONFIG_INTERCONNECT_QCOM_OSM_L3=y
+CONFIG_QCOM_LMH=y
+CONFIG_QCOM_SPMI_TEMP_ALARM=y
+
+# sm8350-hdk
+CONFIG_SM_VIDEOCC_8350=y
+CONFIG_USB_LAN78XX=y
+CONFIG_USB_ONBOARD_DEV=y
+CONFIG_PHY_QCOM_USB_SNPS_FEMTO_V2=y
+CONFIG_PHY_QCOM_QMP=y
+CONFIG_PHY_QCOM_QMP_USB=y
+CONFIG_RESET_QCOM_PDC=y
+CONFIG_QCOM_LLCC=y
diff --git a/drivers/media/ci/build.sh b/drivers/media/ci/build.sh
index 843091250a18..81cb012cb021 100755
--- a/drivers/media/ci/build.sh
+++ b/drivers/media/ci/build.sh
@@ -14,6 +14,7 @@ apt-get install -y libssl-dev
 
 GCC_ARCH="aarch64-linux-gnu"
 DEBIAN_ARCH="arm64"
+DEVICE_TREES="arch/arm64/boot/dts/qcom/sm8350-hdk.dtb"
 
 export ARCH=arm64
 export CROSS_COMPILE="${GCC_ARCH}-"
diff --git a/drivers/media/ci/gitlab-ci.yml b/drivers/media/ci/gitlab-ci.yml
index 6cb2f2826267..845600caacfa 100644
--- a/drivers/media/ci/gitlab-ci.yml
+++ b/drivers/media/ci/gitlab-ci.yml
@@ -129,6 +129,7 @@ stages:
   - build-for-tests
   - build-only
   - code-validation
+  - iris
 
 
 # YAML anchors for rule conditions
diff --git a/drivers/media/ci/hooks/qcom-iris.sh b/drivers/media/ci/hooks/qcom-iris.sh
new file mode 100644
index 000000000000..8407d60850ba
--- /dev/null
+++ b/drivers/media/ci/hooks/qcom-iris.sh
@@ -0,0 +1,19 @@
+# SPDX-License-Identifier: MIT
+# Copyright (c) Qualcomm Technologies, Inc. and/or its subsidiaries.
+#
+# iris (Qualcomm VPU) hooks for fluster_runner.sh, see
+# Documentation/driver-api/media/automated-testing.rst.
+
+FW_CRASH_REGEX="qcom-iris .*: (sys error|received system error|received watchdog interrupt|cpu watchdog error received|error booting up iris firmware)"
+
+driver_setup() {
+    local fw=/usr/lib/firmware/qcom/vpu
+
+    case "${DEVICE_TYPE:-}" in
+    sm8350-hdk)
+        # sm8350-hdk.dts asks for a name gfx-ci/firmware lacks; the
+        # linux-firmware vpu20_p4 blob works under it.
+        [ -e "${fw}/vpu20_p4_sm8350.mbn.xz" ] || ln -s vpu20_p4.mbn.xz "${fw}/vpu20_p4_sm8350.mbn.xz"
+        ;;
+    esac
+}
diff --git a/drivers/media/ci/suites/fluster-sm8350.toml b/drivers/media/ci/suites/fluster-sm8350.toml
new file mode 100644
index 000000000000..933a6839aceb
--- /dev/null
+++ b/drivers/media/ci/suites/fluster-sm8350.toml
@@ -0,0 +1,13 @@
+# deqp-runner fluster suite for iris on sm8350.
+
+[[fluster]]
+bin = "/fluster/fluster.py"
+test_suites_dir = "/fluster/test_suites_ci"
+decoders = [
+    "GStreamer-H.264-V4L2",
+    "GStreamer-H.265-V4L2",
+    "FFmpeg-H.264-v4l2m2m",
+    "FFmpeg-H.265-v4l2m2m",
+    "GStreamer-VP9-V4L2",
+    "FFmpeg-VP9-v4l2m2m",
+]
diff --git a/drivers/media/ci/test.yml b/drivers/media/ci/test.yml
index 7ca16635aebc..c4b05e74e6f5 100644
--- a/drivers/media/ci/test.yml
+++ b/drivers/media/ci/test.yml
@@ -43,3 +43,29 @@
 .ffmpeg:
   variables:
     FLUSTER_BACKEND: FFmpeg
+
+iris:vpu20-p4-sm8350:
+  extends:
+    - .lava-fluster:arm64
+  stage: iris
+  variables:
+    BOOT_METHOD: fastboot
+    DEVICE_TYPE: sm8350-hdk
+    DRIVER_NAME: qcom-iris
+    DTB: ${DEVICE_TYPE}
+    GPU_VERSION: vpu20-p4-sm8350
+    FLUSTER_SUITE: sm8350
+    FLUSTER_BACKEND: GStreamer
+    # Parallel decode sessions (deqp-runner --jobs). At 2 the ffmpeg backend
+    # sees 5x the firmware crashes and many new timeouts, so stay serial.
+    FDO_CI_CONCURRENT: 1
+    KERNEL_IMAGE_NAME: "Image.gz"
+    KERNEL_IMAGE_TYPE: ""
+    RUNNER_TAG: mesa-ci-x86-64-lava-sm8350-hdk
+    LAVA_FIRMWARE: qcom
+    LAVA_FASTBOOT_CMD: "set_active a"
+
+iris:vpu20-p4-sm8350-ffmpeg:
+  extends:
+    - iris:vpu20-p4-sm8350
+    - .ffmpeg
diff --git a/drivers/media/ci/xfails/qcom-iris-vpu20-p4-sm8350-fails.txt b/drivers/media/ci/xfails/qcom-iris-vpu20-p4-sm8350-fails.txt
new file mode 100644
index 000000000000..064c0cc25e90
--- /dev/null
+++ b/drivers/media/ci/xfails/qcom-iris-vpu20-p4-sm8350-fails.txt
@@ -0,0 +1,298 @@
+FFmpeg-H.264-v4l2m2m@CVFC1_Sony_C,Fail
+FFmpeg-H.264-v4l2m2m@FM1_BT_B,Crash
+FFmpeg-H.264-v4l2m2m@FM2_SVA_C,Crash
+FFmpeg-H.264-v4l2m2m@sp2_bt_b,Fail
+FFmpeg-H.265-v4l2m2m@CONFWIN_A_Sony_1,Fail
+FFmpeg-H.265-v4l2m2m@DBLK_A_MAIN10_VIXS_4,Crash
+FFmpeg-H.265-v4l2m2m@INITQP_B_Main10_Sony_1,Crash
+FFmpeg-H.265-v4l2m2m@PICSIZE_A_Bossen_1,Crash
+FFmpeg-H.265-v4l2m2m@PICSIZE_B_Bossen_1,Crash
+FFmpeg-H.265-v4l2m2m@TSUNEQBD_A_MAIN10_Technicolor_2,Crash
+FFmpeg-H.265-v4l2m2m@WPP_A_ericsson_MAIN10_2,Crash
+FFmpeg-H.265-v4l2m2m@WPP_B_ericsson_MAIN10_2,Crash
+FFmpeg-H.265-v4l2m2m@WPP_C_ericsson_MAIN10_2,Crash
+FFmpeg-H.265-v4l2m2m@WPP_D_ericsson_MAIN10_2,Crash
+FFmpeg-H.265-v4l2m2m@WPP_D_ericsson_MAIN_2,Crash
+FFmpeg-H.265-v4l2m2m@WPP_E_ericsson_MAIN10_2,Crash
+FFmpeg-H.265-v4l2m2m@WPP_F_ericsson_MAIN10_2,Crash
+FFmpeg-H.265-v4l2m2m@WP_A_MAIN10_Toshiba_3,Crash
+FFmpeg-H.265-v4l2m2m@WP_MAIN10_B_Toshiba_3,Crash
+FFmpeg-VP9-v4l2m2m@vp90-2-02-size-08x08.webm,Crash
+FFmpeg-VP9-v4l2m2m@vp90-2-02-size-08x10.webm,Crash
+FFmpeg-VP9-v4l2m2m@vp90-2-02-size-08x16.webm,Crash
+FFmpeg-VP9-v4l2m2m@vp90-2-02-size-08x18.webm,Crash
+FFmpeg-VP9-v4l2m2m@vp90-2-02-size-08x32.webm,Crash
+FFmpeg-VP9-v4l2m2m@vp90-2-02-size-08x34.webm,Crash
+FFmpeg-VP9-v4l2m2m@vp90-2-02-size-08x64.webm,Crash
+FFmpeg-VP9-v4l2m2m@vp90-2-02-size-08x66.webm,Crash
+FFmpeg-VP9-v4l2m2m@vp90-2-02-size-10x08.webm,Crash
+FFmpeg-VP9-v4l2m2m@vp90-2-02-size-10x10.webm,Crash
+FFmpeg-VP9-v4l2m2m@vp90-2-02-size-10x16.webm,Crash
+FFmpeg-VP9-v4l2m2m@vp90-2-02-size-10x18.webm,Crash
+FFmpeg-VP9-v4l2m2m@vp90-2-02-size-10x32.webm,Crash
+FFmpeg-VP9-v4l2m2m@vp90-2-02-size-10x34.webm,Crash
+FFmpeg-VP9-v4l2m2m@vp90-2-02-size-10x64.webm,Crash
+FFmpeg-VP9-v4l2m2m@vp90-2-02-size-10x66.webm,Crash
+FFmpeg-VP9-v4l2m2m@vp90-2-02-size-16x08.webm,Crash
+FFmpeg-VP9-v4l2m2m@vp90-2-02-size-16x10.webm,Crash
+FFmpeg-VP9-v4l2m2m@vp90-2-02-size-16x16.webm,Crash
+FFmpeg-VP9-v4l2m2m@vp90-2-02-size-16x18.webm,Crash
+FFmpeg-VP9-v4l2m2m@vp90-2-02-size-16x32.webm,Crash
+FFmpeg-VP9-v4l2m2m@vp90-2-02-size-16x34.webm,Crash
+FFmpeg-VP9-v4l2m2m@vp90-2-02-size-16x64.webm,Crash
+FFmpeg-VP9-v4l2m2m@vp90-2-02-size-16x66.webm,Crash
+FFmpeg-VP9-v4l2m2m@vp90-2-02-size-18x08.webm,Crash
+FFmpeg-VP9-v4l2m2m@vp90-2-02-size-18x10.webm,Crash
+FFmpeg-VP9-v4l2m2m@vp90-2-02-size-18x16.webm,Crash
+FFmpeg-VP9-v4l2m2m@vp90-2-02-size-18x18.webm,Crash
+FFmpeg-VP9-v4l2m2m@vp90-2-02-size-18x32.webm,Crash
+FFmpeg-VP9-v4l2m2m@vp90-2-02-size-18x34.webm,Crash
+FFmpeg-VP9-v4l2m2m@vp90-2-02-size-18x64.webm,Crash
+FFmpeg-VP9-v4l2m2m@vp90-2-02-size-18x66.webm,Crash
+FFmpeg-VP9-v4l2m2m@vp90-2-02-size-32x08.webm,Crash
+FFmpeg-VP9-v4l2m2m@vp90-2-02-size-32x10.webm,Crash
+FFmpeg-VP9-v4l2m2m@vp90-2-02-size-32x16.webm,Crash
+FFmpeg-VP9-v4l2m2m@vp90-2-02-size-32x18.webm,Crash
+FFmpeg-VP9-v4l2m2m@vp90-2-02-size-32x32.webm,Crash
+FFmpeg-VP9-v4l2m2m@vp90-2-02-size-32x34.webm,Crash
+FFmpeg-VP9-v4l2m2m@vp90-2-02-size-32x64.webm,Crash
+FFmpeg-VP9-v4l2m2m@vp90-2-02-size-32x66.webm,Crash
+FFmpeg-VP9-v4l2m2m@vp90-2-02-size-34x08.webm,Crash
+FFmpeg-VP9-v4l2m2m@vp90-2-02-size-34x10.webm,Crash
+FFmpeg-VP9-v4l2m2m@vp90-2-02-size-34x16.webm,Crash
+FFmpeg-VP9-v4l2m2m@vp90-2-02-size-34x18.webm,Crash
+FFmpeg-VP9-v4l2m2m@vp90-2-02-size-34x32.webm,Crash
+FFmpeg-VP9-v4l2m2m@vp90-2-02-size-34x34.webm,Crash
+FFmpeg-VP9-v4l2m2m@vp90-2-02-size-34x64.webm,Crash
+FFmpeg-VP9-v4l2m2m@vp90-2-02-size-34x66.webm,Crash
+FFmpeg-VP9-v4l2m2m@vp90-2-02-size-64x08.webm,Crash
+FFmpeg-VP9-v4l2m2m@vp90-2-02-size-64x10.webm,Crash
+FFmpeg-VP9-v4l2m2m@vp90-2-02-size-64x16.webm,Crash
+FFmpeg-VP9-v4l2m2m@vp90-2-02-size-64x18.webm,Crash
+FFmpeg-VP9-v4l2m2m@vp90-2-02-size-64x32.webm,Crash
+FFmpeg-VP9-v4l2m2m@vp90-2-02-size-64x34.webm,Crash
+FFmpeg-VP9-v4l2m2m@vp90-2-02-size-64x64.webm,Crash
+FFmpeg-VP9-v4l2m2m@vp90-2-02-size-64x66.webm,Crash
+FFmpeg-VP9-v4l2m2m@vp90-2-02-size-66x08.webm,Crash
+FFmpeg-VP9-v4l2m2m@vp90-2-02-size-66x10.webm,Crash
+FFmpeg-VP9-v4l2m2m@vp90-2-02-size-66x16.webm,Crash
+FFmpeg-VP9-v4l2m2m@vp90-2-02-size-66x18.webm,Crash
+FFmpeg-VP9-v4l2m2m@vp90-2-02-size-66x32.webm,Crash
+FFmpeg-VP9-v4l2m2m@vp90-2-02-size-66x34.webm,Crash
+FFmpeg-VP9-v4l2m2m@vp90-2-02-size-66x64.webm,Crash
+FFmpeg-VP9-v4l2m2m@vp90-2-02-size-66x66.webm,Crash
+FFmpeg-VP9-v4l2m2m@vp90-2-14-resize-10frames-fp-tiles-1-2-4-8.webm,Crash
+FFmpeg-VP9-v4l2m2m@vp90-2-14-resize-10frames-fp-tiles-8-4-2-1.webm,Crash
+FFmpeg-VP9-v4l2m2m@vp90-2-14-resize-fp-tiles-1-2.webm,Crash
+FFmpeg-VP9-v4l2m2m@vp90-2-14-resize-fp-tiles-1-4.webm,Crash
+FFmpeg-VP9-v4l2m2m@vp90-2-21-resize_inter_1280x720_5_1-2.webm,Fail
+FFmpeg-VP9-v4l2m2m@vp90-2-21-resize_inter_1280x720_5_3-4.webm,Fail
+FFmpeg-VP9-v4l2m2m@vp90-2-21-resize_inter_1280x720_7_1-2.webm,Fail
+FFmpeg-VP9-v4l2m2m@vp90-2-21-resize_inter_1280x720_7_3-4.webm,Fail
+FFmpeg-VP9-v4l2m2m@vp90-2-21-resize_inter_1920x1080_5_1-2.webm,Fail
+FFmpeg-VP9-v4l2m2m@vp90-2-21-resize_inter_1920x1080_5_3-4.webm,Fail
+FFmpeg-VP9-v4l2m2m@vp90-2-21-resize_inter_1920x1080_7_1-2.webm,Fail
+FFmpeg-VP9-v4l2m2m@vp90-2-21-resize_inter_1920x1080_7_3-4.webm,Fail
+FFmpeg-VP9-v4l2m2m@vp90-2-21-resize_inter_320x180_5_1-2.webm,Fail
+FFmpeg-VP9-v4l2m2m@vp90-2-21-resize_inter_320x180_5_3-4.webm,Fail
+FFmpeg-VP9-v4l2m2m@vp90-2-21-resize_inter_320x180_7_1-2.webm,Fail
+FFmpeg-VP9-v4l2m2m@vp90-2-21-resize_inter_320x180_7_3-4.webm,Fail
+FFmpeg-VP9-v4l2m2m@vp90-2-21-resize_inter_320x240_5_1-2.webm,Fail
+FFmpeg-VP9-v4l2m2m@vp90-2-21-resize_inter_320x240_5_3-4.webm,Fail
+FFmpeg-VP9-v4l2m2m@vp90-2-21-resize_inter_320x240_7_1-2.webm,Fail
+FFmpeg-VP9-v4l2m2m@vp90-2-21-resize_inter_320x240_7_3-4.webm,Fail
+FFmpeg-VP9-v4l2m2m@vp90-2-21-resize_inter_640x360_5_1-2.webm,Fail
+FFmpeg-VP9-v4l2m2m@vp90-2-21-resize_inter_640x360_5_3-4.webm,Fail
+FFmpeg-VP9-v4l2m2m@vp90-2-21-resize_inter_640x360_7_1-2.webm,Fail
+FFmpeg-VP9-v4l2m2m@vp90-2-21-resize_inter_640x360_7_3-4.webm,Fail
+FFmpeg-VP9-v4l2m2m@vp90-2-21-resize_inter_640x480_5_1-2.webm,Fail
+FFmpeg-VP9-v4l2m2m@vp90-2-21-resize_inter_640x480_5_3-4.webm,Fail
+FFmpeg-VP9-v4l2m2m@vp90-2-21-resize_inter_640x480_7_1-2.webm,Fail
+FFmpeg-VP9-v4l2m2m@vp90-2-21-resize_inter_640x480_7_3-4.webm,Fail
+FFmpeg-VP9-v4l2m2m@vp90-2-22-svc_1280x720_3.ivf,Fail
+FFmpeg-VP9-v4l2m2m@vp91-2-04-yuv422.webm,Crash
+FFmpeg-VP9-v4l2m2m@vp91-2-04-yuv444.webm,Crash
+GStreamer-H.264-V4L2@FM1_BT_B,Crash
+GStreamer-H.264-V4L2@FM1_FT_E,Crash
+GStreamer-H.264-V4L2@FM2_SVA_C,Crash
+GStreamer-H.264-V4L2@SP1_BT_A,Fail
+GStreamer-H.264-V4L2@sp2_bt_b,Fail
+GStreamer-H.265-V4L2@DBLK_A_MAIN10_VIXS_4,Crash
+GStreamer-H.265-V4L2@INITQP_B_Main10_Sony_1,Crash
+GStreamer-H.265-V4L2@PICSIZE_A_Bossen_1,Crash
+GStreamer-H.265-V4L2@PICSIZE_B_Bossen_1,Crash
+GStreamer-H.265-V4L2@TSUNEQBD_A_MAIN10_Technicolor_2,Crash
+GStreamer-H.265-V4L2@WPP_A_ericsson_MAIN10_2,Crash
+GStreamer-H.265-V4L2@WPP_B_ericsson_MAIN10_2,Crash
+GStreamer-H.265-V4L2@WPP_C_ericsson_MAIN10_2,Crash
+GStreamer-H.265-V4L2@WPP_D_ericsson_MAIN10_2,Crash
+GStreamer-H.265-V4L2@WPP_D_ericsson_MAIN_2,Crash
+GStreamer-H.265-V4L2@WPP_E_ericsson_MAIN10_2,Crash
+GStreamer-H.265-V4L2@WPP_F_ericsson_MAIN10_2,Crash
+GStreamer-H.265-V4L2@WP_A_MAIN10_Toshiba_3,Crash
+GStreamer-H.265-V4L2@WP_MAIN10_B_Toshiba_3,Crash
+GStreamer-VP9-V4L2@vp90-2-02-size-08x08.webm,Crash
+GStreamer-VP9-V4L2@vp90-2-02-size-08x10.webm,Crash
+GStreamer-VP9-V4L2@vp90-2-02-size-08x16.webm,Crash
+GStreamer-VP9-V4L2@vp90-2-02-size-08x18.webm,Crash
+GStreamer-VP9-V4L2@vp90-2-02-size-08x32.webm,Crash
+GStreamer-VP9-V4L2@vp90-2-02-size-08x34.webm,Crash
+GStreamer-VP9-V4L2@vp90-2-02-size-08x64.webm,Crash
+GStreamer-VP9-V4L2@vp90-2-02-size-08x66.webm,Crash
+GStreamer-VP9-V4L2@vp90-2-02-size-10x08.webm,Crash
+GStreamer-VP9-V4L2@vp90-2-02-size-10x10.webm,Crash
+GStreamer-VP9-V4L2@vp90-2-02-size-10x16.webm,Crash
+GStreamer-VP9-V4L2@vp90-2-02-size-10x18.webm,Crash
+GStreamer-VP9-V4L2@vp90-2-02-size-10x32.webm,Crash
+GStreamer-VP9-V4L2@vp90-2-02-size-10x34.webm,Crash
+GStreamer-VP9-V4L2@vp90-2-02-size-10x64.webm,Crash
+GStreamer-VP9-V4L2@vp90-2-02-size-10x66.webm,Crash
+GStreamer-VP9-V4L2@vp90-2-02-size-16x08.webm,Crash
+GStreamer-VP9-V4L2@vp90-2-02-size-16x10.webm,Crash
+GStreamer-VP9-V4L2@vp90-2-02-size-16x16.webm,Crash
+GStreamer-VP9-V4L2@vp90-2-02-size-16x18.webm,Crash
+GStreamer-VP9-V4L2@vp90-2-02-size-16x32.webm,Crash
+GStreamer-VP9-V4L2@vp90-2-02-size-16x34.webm,Crash
+GStreamer-VP9-V4L2@vp90-2-02-size-16x64.webm,Crash
+GStreamer-VP9-V4L2@vp90-2-02-size-16x66.webm,Crash
+GStreamer-VP9-V4L2@vp90-2-02-size-18x08.webm,Crash
+GStreamer-VP9-V4L2@vp90-2-02-size-18x10.webm,Crash
+GStreamer-VP9-V4L2@vp90-2-02-size-18x16.webm,Crash
+GStreamer-VP9-V4L2@vp90-2-02-size-18x18.webm,Crash
+GStreamer-VP9-V4L2@vp90-2-02-size-18x32.webm,Crash
+GStreamer-VP9-V4L2@vp90-2-02-size-18x34.webm,Crash
+GStreamer-VP9-V4L2@vp90-2-02-size-18x64.webm,Crash
+GStreamer-VP9-V4L2@vp90-2-02-size-18x66.webm,Crash
+GStreamer-VP9-V4L2@vp90-2-02-size-32x08.webm,Crash
+GStreamer-VP9-V4L2@vp90-2-02-size-32x10.webm,Crash
+GStreamer-VP9-V4L2@vp90-2-02-size-32x16.webm,Crash
+GStreamer-VP9-V4L2@vp90-2-02-size-32x18.webm,Crash
+GStreamer-VP9-V4L2@vp90-2-02-size-32x32.webm,Crash
+GStreamer-VP9-V4L2@vp90-2-02-size-32x34.webm,Crash
+GStreamer-VP9-V4L2@vp90-2-02-size-32x64.webm,Crash
+GStreamer-VP9-V4L2@vp90-2-02-size-32x66.webm,Crash
+GStreamer-VP9-V4L2@vp90-2-02-size-34x08.webm,Crash
+GStreamer-VP9-V4L2@vp90-2-02-size-34x10.webm,Crash
+GStreamer-VP9-V4L2@vp90-2-02-size-34x16.webm,Crash
+GStreamer-VP9-V4L2@vp90-2-02-size-34x18.webm,Crash
+GStreamer-VP9-V4L2@vp90-2-02-size-34x32.webm,Crash
+GStreamer-VP9-V4L2@vp90-2-02-size-34x34.webm,Crash
+GStreamer-VP9-V4L2@vp90-2-02-size-34x64.webm,Crash
+GStreamer-VP9-V4L2@vp90-2-02-size-34x66.webm,Crash
+GStreamer-VP9-V4L2@vp90-2-02-size-64x08.webm,Crash
+GStreamer-VP9-V4L2@vp90-2-02-size-64x10.webm,Crash
+GStreamer-VP9-V4L2@vp90-2-02-size-64x16.webm,Crash
+GStreamer-VP9-V4L2@vp90-2-02-size-64x18.webm,Crash
+GStreamer-VP9-V4L2@vp90-2-02-size-64x32.webm,Crash
+GStreamer-VP9-V4L2@vp90-2-02-size-64x34.webm,Crash
+GStreamer-VP9-V4L2@vp90-2-02-size-64x64.webm,Crash
+GStreamer-VP9-V4L2@vp90-2-02-size-64x66.webm,Crash
+GStreamer-VP9-V4L2@vp90-2-02-size-66x08.webm,Crash
+GStreamer-VP9-V4L2@vp90-2-02-size-66x10.webm,Crash
+GStreamer-VP9-V4L2@vp90-2-02-size-66x16.webm,Crash
+GStreamer-VP9-V4L2@vp90-2-02-size-66x18.webm,Crash
+GStreamer-VP9-V4L2@vp90-2-02-size-66x32.webm,Crash
+GStreamer-VP9-V4L2@vp90-2-02-size-66x34.webm,Crash
+GStreamer-VP9-V4L2@vp90-2-02-size-66x64.webm,Crash
+GStreamer-VP9-V4L2@vp90-2-02-size-66x66.webm,Crash
+GStreamer-VP9-V4L2@vp91-2-04-yuv422.webm,Crash
+GStreamer-VP9-V4L2@vp91-2-04-yuv444.webm,Crash
+
+# Interlaced (field, MBAFF and PAFF) H.264 streams: no interlaced decode
+# support yet.
+FFmpeg-H.264-v4l2m2m@CABREF3_Sand_D,Crash
+FFmpeg-H.264-v4l2m2m@CAFI1_SVA_C,Crash
+FFmpeg-H.264-v4l2m2m@CAMA1_Sony_C,Crash
+FFmpeg-H.264-v4l2m2m@CAMA1_TOSHIBA_B,Crash
+FFmpeg-H.264-v4l2m2m@CAMA3_Sand_E,Crash
+FFmpeg-H.264-v4l2m2m@CAMANL1_TOSHIBA_B,Crash
+FFmpeg-H.264-v4l2m2m@CAMANL2_TOSHIBA_B,Crash
+FFmpeg-H.264-v4l2m2m@CAMANL3_Sand_E,Crash
+FFmpeg-H.264-v4l2m2m@CAMP_MOT_MBAFF_L30,Crash
+FFmpeg-H.264-v4l2m2m@CAMP_MOT_MBAFF_L31,Crash
+FFmpeg-H.264-v4l2m2m@CANLMA2_Sony_C,Crash
+FFmpeg-H.264-v4l2m2m@CANLMA3_Sony_C,Crash
+FFmpeg-H.264-v4l2m2m@CAPA1_TOSHIBA_B,Crash
+FFmpeg-H.264-v4l2m2m@CAPAMA3_Sand_F,Crash
+FFmpeg-H.264-v4l2m2m@CVCANLMA2_Sony_C,Crash
+FFmpeg-H.264-v4l2m2m@CVFI1_SVA_C,Crash
+FFmpeg-H.264-v4l2m2m@CVFI1_Sony_D,Crash
+FFmpeg-H.264-v4l2m2m@CVFI2_SVA_C,Crash
+FFmpeg-H.264-v4l2m2m@CVFI2_Sony_H,Crash
+FFmpeg-H.264-v4l2m2m@CVMA1_Sony_D,Crash
+FFmpeg-H.264-v4l2m2m@CVMA1_TOSHIBA_B,Crash
+FFmpeg-H.264-v4l2m2m@CVMANL1_TOSHIBA_B,Crash
+FFmpeg-H.264-v4l2m2m@CVMANL2_TOSHIBA_B,Crash
+FFmpeg-H.264-v4l2m2m@CVMAPAQP3_Sony_E,Crash
+FFmpeg-H.264-v4l2m2m@CVMP_MOT_FLD_L30_B,Crash
+FFmpeg-H.264-v4l2m2m@CVMP_MOT_FRM_L31_B,Crash
+FFmpeg-H.264-v4l2m2m@CVNLFI1_Sony_C,Crash
+FFmpeg-H.264-v4l2m2m@CVNLFI2_Sony_H,Crash
+FFmpeg-H.264-v4l2m2m@CVPA1_TOSHIBA_B,Crash
+FFmpeg-H.264-v4l2m2m@FI1_Sony_E,Crash
+FFmpeg-H.264-v4l2m2m@Sharp_MP_Field_1_B,Crash
+FFmpeg-H.264-v4l2m2m@Sharp_MP_Field_2_B,Crash
+FFmpeg-H.264-v4l2m2m@Sharp_MP_Field_3_B,Crash
+FFmpeg-H.264-v4l2m2m@Sharp_MP_PAFF_1r2,Crash
+FFmpeg-H.264-v4l2m2m@Sharp_MP_PAFF_2r,Crash
+FFmpeg-H.264-v4l2m2m@cabac_mot_fld0_full,Crash
+FFmpeg-H.264-v4l2m2m@cabac_mot_mbaff0_full,Crash
+FFmpeg-H.264-v4l2m2m@cabac_mot_picaff0_full,Crash
+FFmpeg-H.264-v4l2m2m@cama1_vtc_c,Crash
+FFmpeg-H.264-v4l2m2m@cama2_vtc_b,Crash
+FFmpeg-H.264-v4l2m2m@cama3_vtc_b,Crash
+FFmpeg-H.264-v4l2m2m@cavlc_mot_fld0_full_B,Crash
+FFmpeg-H.264-v4l2m2m@cavlc_mot_mbaff0_full_B,Crash
+FFmpeg-H.264-v4l2m2m@cavlc_mot_picaff0_full_B,Crash
+GStreamer-H.264-V4L2@CABREF3_Sand_D,Crash
+GStreamer-H.264-V4L2@CAFI1_SVA_C,Crash
+GStreamer-H.264-V4L2@CAMA1_Sony_C,Crash
+GStreamer-H.264-V4L2@CAMA1_TOSHIBA_B,Crash
+GStreamer-H.264-V4L2@CAMA3_Sand_E,Crash
+GStreamer-H.264-V4L2@CAMACI3_Sony_C,Crash
+GStreamer-H.264-V4L2@CAMANL1_TOSHIBA_B,Crash
+GStreamer-H.264-V4L2@CAMANL2_TOSHIBA_B,Crash
+GStreamer-H.264-V4L2@CAMANL3_Sand_E,Crash
+GStreamer-H.264-V4L2@CAMASL3_Sony_B,Crash
+GStreamer-H.264-V4L2@CAMP_MOT_MBAFF_L30,Crash
+GStreamer-H.264-V4L2@CAMP_MOT_MBAFF_L31,Crash
+GStreamer-H.264-V4L2@CANLMA2_Sony_C,Crash
+GStreamer-H.264-V4L2@CANLMA3_Sony_C,Crash
+GStreamer-H.264-V4L2@CAPA1_TOSHIBA_B,Crash
+GStreamer-H.264-V4L2@CAPAMA3_Sand_F,Crash
+GStreamer-H.264-V4L2@CVCANLMA2_Sony_C,Crash
+GStreamer-H.264-V4L2@CVFI1_SVA_C,Crash
+GStreamer-H.264-V4L2@CVFI1_Sony_D,Crash
+GStreamer-H.264-V4L2@CVFI2_SVA_C,Crash
+GStreamer-H.264-V4L2@CVFI2_Sony_H,Crash
+GStreamer-H.264-V4L2@CVMA1_Sony_D,Crash
+GStreamer-H.264-V4L2@CVMA1_TOSHIBA_B,Crash
+GStreamer-H.264-V4L2@CVMANL1_TOSHIBA_B,Crash
+GStreamer-H.264-V4L2@CVMANL2_TOSHIBA_B,Crash
+GStreamer-H.264-V4L2@CVMAPAQP3_Sony_E,Crash
+GStreamer-H.264-V4L2@CVMAQP2_Sony_G,Crash
+GStreamer-H.264-V4L2@CVMAQP3_Sony_D,Crash
+GStreamer-H.264-V4L2@CVMP_MOT_FLD_L30_B,Crash
+GStreamer-H.264-V4L2@CVMP_MOT_FRM_L31_B,Crash
+GStreamer-H.264-V4L2@CVNLFI1_Sony_C,Crash
+GStreamer-H.264-V4L2@CVNLFI2_Sony_H,Crash
+GStreamer-H.264-V4L2@CVPA1_TOSHIBA_B,Crash
+GStreamer-H.264-V4L2@FI1_Sony_E,Crash
+GStreamer-H.264-V4L2@MR6_BT_B,Crash
+GStreamer-H.264-V4L2@MR7_BT_B,Crash
+GStreamer-H.264-V4L2@MR8_BT_B,Crash
+GStreamer-H.264-V4L2@MR9_BT_B,Crash
+GStreamer-H.264-V4L2@Sharp_MP_Field_1_B,Crash
+GStreamer-H.264-V4L2@Sharp_MP_Field_2_B,Crash
+GStreamer-H.264-V4L2@Sharp_MP_Field_3_B,Crash
+GStreamer-H.264-V4L2@Sharp_MP_PAFF_1r2,Crash
+GStreamer-H.264-V4L2@Sharp_MP_PAFF_2r,Crash
+GStreamer-H.264-V4L2@cabac_mot_fld0_full,Crash
+GStreamer-H.264-V4L2@cabac_mot_mbaff0_full,Crash
+GStreamer-H.264-V4L2@cabac_mot_picaff0_full,Crash
+GStreamer-H.264-V4L2@cama1_vtc_c,Crash
+GStreamer-H.264-V4L2@cama2_vtc_b,Crash
+GStreamer-H.264-V4L2@cama3_vtc_b,Crash
+GStreamer-H.264-V4L2@cavlc_mot_fld0_full_B,Crash
+GStreamer-H.264-V4L2@cavlc_mot_mbaff0_full_B,Crash
+GStreamer-H.264-V4L2@cavlc_mot_picaff0_full_B,Crash
diff --git a/drivers/media/ci/xfails/qcom-iris-vpu20-p4-sm8350-flakes.txt b/drivers/media/ci/xfails/qcom-iris-vpu20-p4-sm8350-flakes.txt
new file mode 100644
index 000000000000..00ba654eed4d
--- /dev/null
+++ b/drivers/media/ci/xfails/qcom-iris-vpu20-p4-sm8350-flakes.txt
@@ -0,0 +1,77 @@
+# Known-flaky tests on iris / vpu20-p4-sm8350. One POSIX-extended regex per line,
+# matched against the full "<decoder>@<vector>" test name. '#' starts a comment.
+#
+# Only add a vector here after trying a lower --jobs and a higher timeout; a
+# genuine flake rerun that then passes is reported as Flake rather than Fail.
+
+# ffmpeg: alternates between Fail and Timeout from run to run.
+^FFmpeg-H.265-v4l2m2m@RAP_B_Bossen_2$
+
+# ffmpeg: alternates between Error and Fail.
+^FFmpeg-H.264-v4l2m2m@FM1_FT_E$
+
+# GStreamer intermittently hangs on these (pass in ~5 s, otherwise time out).
+^GStreamer-H.265-V4L2@SAODBLK_[AB]_MainConcept_4$
+
+# GStreamer: failed once, passed on retry, no firmware crash.
+^GStreamer-H.264-V4L2@MR5_TANDBERG_C$
+
+# GStreamer: the output depends on the previous decode. It passed every time
+# after VPSID_A_VIDYO_2 but mostly gave the same wrong frames right after
+# itself, on both CI kernels. No firmware crash.
+^GStreamer-H.265-V4L2@VPSSPSPPS_A_MainConcept_1$
+
+# Results change from run to run in CI; not investigated yet.
+^FFmpeg-H\.264-v4l2m2m@CAMACI3_Sony_C$
+^FFmpeg-H\.264-v4l2m2m@CAMASL3_Sony_B$
+^FFmpeg-H\.264-v4l2m2m@CVMAQP3_Sony_D$
+^FFmpeg-H\.264-v4l2m2m@MR6_BT_B$
+^FFmpeg-H\.264-v4l2m2m@MR7_BT_B$
+^FFmpeg-H\.264-v4l2m2m@MR9_BT_B$
+^FFmpeg-H\.264-v4l2m2m@SP1_BT_A$
+^FFmpeg-VP9-v4l2m2m@vp90-2-05-resize\.ivf$
+^FFmpeg-VP9-v4l2m2m@vp90-2-14-resize-10frames-fp-tiles-1-2\.webm$
+^FFmpeg-VP9-v4l2m2m@vp90-2-14-resize-10frames-fp-tiles-1-4\.webm$
+^FFmpeg-VP9-v4l2m2m@vp90-2-14-resize-10frames-fp-tiles-1-8\.webm$
+^FFmpeg-VP9-v4l2m2m@vp90-2-14-resize-10frames-fp-tiles-2-1\.webm$
+^FFmpeg-VP9-v4l2m2m@vp90-2-14-resize-10frames-fp-tiles-2-4\.webm$
+^FFmpeg-VP9-v4l2m2m@vp90-2-14-resize-10frames-fp-tiles-2-8\.webm$
+^FFmpeg-VP9-v4l2m2m@vp90-2-14-resize-10frames-fp-tiles-4-1\.webm$
+^FFmpeg-VP9-v4l2m2m@vp90-2-14-resize-10frames-fp-tiles-4-2\.webm$
+^FFmpeg-VP9-v4l2m2m@vp90-2-14-resize-10frames-fp-tiles-4-8\.webm$
+^FFmpeg-VP9-v4l2m2m@vp90-2-14-resize-10frames-fp-tiles-8-1\.webm$
+^FFmpeg-VP9-v4l2m2m@vp90-2-14-resize-10frames-fp-tiles-8-2\.webm$
+^FFmpeg-VP9-v4l2m2m@vp90-2-14-resize-10frames-fp-tiles-8-4\.webm$
+^FFmpeg-VP9-v4l2m2m@vp90-2-14-resize-fp-tiles-1-16\.webm$
+^FFmpeg-VP9-v4l2m2m@vp90-2-14-resize-fp-tiles-1-2-4-8-16\.webm$
+^FFmpeg-VP9-v4l2m2m@vp90-2-14-resize-fp-tiles-1-8\.webm$
+^FFmpeg-VP9-v4l2m2m@vp90-2-14-resize-fp-tiles-16-1\.webm$
+^FFmpeg-VP9-v4l2m2m@vp90-2-14-resize-fp-tiles-16-2\.webm$
+^FFmpeg-VP9-v4l2m2m@vp90-2-14-resize-fp-tiles-16-4\.webm$
+^FFmpeg-VP9-v4l2m2m@vp90-2-14-resize-fp-tiles-16-8-4-2-1\.webm$
+^FFmpeg-VP9-v4l2m2m@vp90-2-14-resize-fp-tiles-16-8\.webm$
+^FFmpeg-VP9-v4l2m2m@vp90-2-14-resize-fp-tiles-2-16\.webm$
+^FFmpeg-VP9-v4l2m2m@vp90-2-14-resize-fp-tiles-2-1\.webm$
+^FFmpeg-VP9-v4l2m2m@vp90-2-14-resize-fp-tiles-2-4\.webm$
+^FFmpeg-VP9-v4l2m2m@vp90-2-14-resize-fp-tiles-2-8\.webm$
+^FFmpeg-VP9-v4l2m2m@vp90-2-14-resize-fp-tiles-4-16\.webm$
+^FFmpeg-VP9-v4l2m2m@vp90-2-14-resize-fp-tiles-4-1\.webm$
+^FFmpeg-VP9-v4l2m2m@vp90-2-14-resize-fp-tiles-4-2\.webm$
+^FFmpeg-VP9-v4l2m2m@vp90-2-14-resize-fp-tiles-4-8\.webm$
+^FFmpeg-VP9-v4l2m2m@vp90-2-14-resize-fp-tiles-8-16\.webm$
+^FFmpeg-VP9-v4l2m2m@vp90-2-14-resize-fp-tiles-8-1\.webm$
+^FFmpeg-VP9-v4l2m2m@vp90-2-14-resize-fp-tiles-8-2\.webm$
+^FFmpeg-VP9-v4l2m2m@vp90-2-14-resize-fp-tiles-8-4\.webm$
+^FFmpeg-VP9-v4l2m2m@vp90-2-18-resize\.ivf$
+^GStreamer-H\.265-V4L2@AMP_D_Hisilicon_3$
+^GStreamer-H\.265-V4L2@AMP_E_Hisilicon_3$
+^GStreamer-H\.265-V4L2@AMP_F_Hisilicon_3$
+^GStreamer-H\.265-V4L2@MVDL1ZERO_A_docomo_4$
+^GStreamer-H\.265-V4L2@TILES_A_Cisco_2$
+^GStreamer-H\.265-V4L2@TILES_B_Cisco_1$
+^GStreamer-VP9-V4L2@vp90-2-14-resize-10frames-fp-tiles-8-1\.webm$
+^GStreamer-VP9-V4L2@vp90-2-14-resize-10frames-fp-tiles-8-2\.webm$
+^GStreamer-VP9-V4L2@vp90-2-14-resize-10frames-fp-tiles-8-4-2-1\.webm$
+^GStreamer-VP9-V4L2@vp90-2-14-resize-10frames-fp-tiles-8-4\.webm$
+^GStreamer-VP9-V4L2@vp90-2-14-resize-fp-tiles-16-8\.webm$
+^GStreamer-VP9-V4L2@vp90-2-14-resize-fp-tiles-8-16\.webm$
diff --git a/drivers/media/ci/xfails/qcom-iris-vpu20-p4-sm8350-skips.txt b/drivers/media/ci/xfails/qcom-iris-vpu20-p4-sm8350-skips.txt
new file mode 100644
index 000000000000..55f42a8833ec
--- /dev/null
+++ b/drivers/media/ci/xfails/qcom-iris-vpu20-p4-sm8350-skips.txt
@@ -0,0 +1,21 @@
+# Tests skipped on iris / vpu20-p4-sm8350. One POSIX-extended regex per line,
+# matched against the full "<decoder>@<vector>" test name. '#' starts a comment.
+#
+# Only for vectors that break other tests (firmware crash, IOMMU fault, ...).
+# A vector that just fails on its own belongs in -fails.txt instead.
+
+# Under ffmpeg these crash the VPU firmware ("qcom-iris: sys error ...
+# data2:deadbead") and the decode hangs until fluster times out.
+^FFmpeg-H.264-v4l2m2m@CABA2_Sony_E$
+^FFmpeg-H.264-v4l2m2m@CACQP3_Sony_D$
+^FFmpeg-H.264-v4l2m2m@CVMAQP2_Sony_G$
+^FFmpeg-H.264-v4l2m2m@CVSE3_Sony_H$
+^FFmpeg-H.264-v4l2m2m@MR8_BT_B$
+^FFmpeg-H.264-v4l2m2m@SVA_BA1_B$
+^FFmpeg-H.265-v4l2m2m@VPSSPSPPS_A_MainConcept_1$
+^FFmpeg-H.265-v4l2m2m@WPP_E_ericsson_MAIN_2$
+
+# Same firmware crash under GStreamer VP9.
+^GStreamer-VP9-V4L2@vp90-2-02-size-lf-1920x1080\.webm$
+^GStreamer-VP9-V4L2@vp90-2-22-svc_1280x720_1\.webm$
+^GStreamer-VP9-V4L2@vp90-2-22-svc_1280x720_3\.ivf$

-- 
2.47.3


