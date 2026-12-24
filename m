Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AED1C606A321
	for <linux-arm-kernel@archiver.kernel.org>; Thu, 24 Dec 2026 23:31:46 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=oo4d0XeK;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=B+XLQEYX;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=iuP1inG6
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Cc:To:In-Reply-To:References
	:Message-Id:Content-Transfer-Encoding:Content-Type:MIME-Version:Subject:Date:
	From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=sqsDOclykJ7cAxNeSBXnLY9K30ZCZt7Gk8LdPCZt3iA=; b=oo4d0XeKdjCDWU
	bVoAvud1tALIreqNya4ojFr6Bo+9/18+V1RUlGrnX2R8wmNBFh8wewuNEnMji2w1AwjjaF297xDxG
	HyGT+gi+pLiYA2sYVXo/oDNeiKach3aJftk9FuZUq8E1WaacisqnMEczS9mTbhPELHy1bbbrtwZMG
	ipRDs6Sn3GEznHeEHMUbKQHOijf4QDY7cL+ghIFTYEubYK4ax0xR6vkn2R++ZaoEde95ItZbHGnyi
	gnoO8ugt+yxsh/xExobXH8E8Bh/WSm5mHxpCSKy7AuufcIUnijbHAf0zEAyej5tDY3kdwwlo9chz7
	XFiA1aDFrVU3ryu0dawg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgsHc-0000000Flya-1APg;
	Thu, 24 Dec 2026 23:31:40 +0000
Received: from mx0b-0031df01.pphosted.com ([205.220.180.131])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgsHU-0000000Flrp-2grl
	for linux-arm-kernel@lists.infradead.org;
	Thu, 24 Dec 2026 23:31:34 +0000
Received: from pps.filterd (m0279870.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BOKkSgY2522965
	for <linux-arm-kernel@lists.infradead.org>; Thu, 24 Dec 2026 23:31:31 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	sqsDOclykJ7cAxNeSBXnLY9K30ZCZt7Gk8LdPCZt3iA=; b=B+XLQEYXb6loRZAq
	dsfM74lgpKgFK+Y1btmDXXnOdibRsMkGhWgfYb5Uyi5Q01oRx3KMCGs/cdy9/oz0
	atdXwwf12xGvlkcK+MVymf0R0jWqySBA6vF8pn7wl0FgdEQR6DY6LyiIohKp114V
	VEdB+W9GuSyU/kE+qx5qMF+W4Fn/JQbXeL5wmA1ubpbYWzgvy7ZkPbvJXA6zqKqQ
	VVwdKvnG4DWbtSrLSmgQf1WADrAysD1Db0XsysETVSPrvR2NNM5dsiT+5jbD0/a1
	pSFvxnHdf/KKA96YKsMDaWR2iPZh7dV/asV+fIeka4/YA12DdMh0XFMPIdXKGu0M
	DFM7uw==
Received: from mail-qk1-f198.google.com (mail-qk1-f198.google.com [209.85.222.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jrmamv9h5-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-kernel@lists.infradead.org>; Thu, 24 Dec 2026 23:31:31 +0000 (GMT)
Received: by mail-qk1-f198.google.com with SMTP id af79cd13be357-93f37c94ceeso545842385a.1
        for <linux-arm-kernel@lists.infradead.org>; Thu, 24 Dec 2026 15:31:31 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1798155091; x=1798759891; darn=lists.infradead.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=sqsDOclykJ7cAxNeSBXnLY9K30ZCZt7Gk8LdPCZt3iA=;
        b=iuP1inG6eMDfrQV6i5nrSmwZObE+xiQG2VgoOzWbpbsV/5D93YBfDBnn5NDXwk7KJb
         HMCZANGSAak44AkKG2lX7GRIo1DM4SD2hQRYE3mXmQQGVe+Zo1AddTcvjAVIzi1h33+m
         j1qPBpfgNQcqLXnr5FqQmK5D0Y2H63b1ZWv0kwjtkUylDvzBzrdYhTqQtpP4IIFJjKRv
         52mePk1H5TjOArWHW8vIOOJ1NCkh7dnQXjD2V0HfpXfh8VCklhFyWMHYL/WzugqaKatj
         4gfN4hd9YMeFT6bkP8UA0MzHPaFpUszlVpxG2WplkRmDBZcRbt/N2sLiabMAXCZNOpnT
         AFlA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798155091; x=1798759891;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=sqsDOclykJ7cAxNeSBXnLY9K30ZCZt7Gk8LdPCZt3iA=;
        b=DI5YULOfxiYn+2fLQwn/urB3MJQhEd9XmlHArlIH19No8D0gPmMPZDtaEM7sE7jO+p
         BenV2if5DTuZI1YtuPdZm/4WEat3VOxoe8XoaoSiNyFJ5DZ/NThtAc7TH1HtSTb1kHSO
         6ZbHIDyVsDDsjTvRUc2DdZa8YV08czQQ17PPOou3kdcs6q9Omv54KjyHfV9LKrJfixvm
         do/EkRAxrEV8jrXRLBsvViZmd7HcRoHrmRaiCb2lVbR6sS3pX8HKHLrOAQ4iLD8XaH+7
         rMeYhFrk9wrb6rza7AQly/PPQXp13uuOSSm1vvDRfDZmaODIwTxpYOCf82QxpPGYNdn8
         nPcA==
X-Forwarded-Encrypted: i=1; AL+hErFoVEJ4K+eFZuLo42g9SuOE2rMzpX7bzWLa9j7Q8YZe5woPOodDe/XDSfIvOxkkT1cwtE1EwlU43EfNNFkhYs1O@lists.infradead.org
X-Gm-Message-State: AB4q+uG5sbuubeVmhvM2krZ38Jp99C2XYSMzSR2qnHf7Y50NZkLckByT
	1HKb7QlB6zklZmXl8m6Jhng0CLxLe/eAQQTUzpGHU1FDqIyhqGzFuGC0KZ5U2ye27IQynEFcm8W
	kUv/WsohO7iwejvdv5Qqo7V+1IMRTLTT1cpIzBMk3InHLohVa9tDUKPwGAjVWYLaCdiyILXt2MT
	75qw==
X-Gm-Gg: AZFdTZdC48reOLwe0mMZibgRt55BRDwdUNnsq1FWHUafJi0c8TVVF5jJA3TaKqe6jbp
	iPgwPgvhaT+G6R8ScCefnKZZryd9U6ghAwPnQE3KIKpuiP2VQmZixWInpFDlB9qCQIxhMMwdw7T
	I6l+3I4/4EIwoMgHR26PSr3pnrgHIUJC4t7D/tV06wezPMOdSzfqlWeNu2UJAhIgQZytUV6lTmg
	muuq6Tp2Rh4Xos63VfvKnHuwOIDQcgGI2cpgPczvaIwlmTX75vaLAJSoYf3YsRd47I6GAFu+KlE
	wbXkUCdpPDyCGu9un0oN1mH0d+Cz+1fdgCp3KVhI0z+9aVdbgv/mTDWUWXk4SomBur3GJbbGQ2N
	QhKueUqlLbNygJIaKSBtow+C1OzDq/sazirhXdzJJdI24Zs+FO1H99Nj+PZzKtZqKA7U/6TyusK
	mdjVSgIvgo8abFZ3rW7l7Xn3o91U/rK7TSw3kOS0AYgMDNx4zjbumfZaqMgHTFAXUzuG+cnnb0
X-Received: by 2002:a05:620a:f11:b0:94a:68ac:6232 with SMTP id af79cd13be357-9559e423cd1mr1998113985a.1.1798155090965;
        Thu, 24 Dec 2026 15:31:30 -0800 (PST)
X-Received: by 2002:a05:620a:f11:b0:94a:68ac:6232 with SMTP id af79cd13be357-9559e423cd1mr1998108685a.1.1798155090504;
        Thu, 24 Dec 2026 15:31:30 -0800 (PST)
Received: from umbar.lan (2001-14ba-a073-af00-264b-feff-fe8b-be8a.rev.dnainternet.fi. [2001:14ba:a073:af00:264b:feff:fe8b:be8a])
        by smtp.gmail.com with ESMTPSA id 2adb3069b0e04-5c57e9b8663sm3256097e87.17.2026.12.24.15.31.21
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 24 Dec 2026 15:31:21 -0800 (PST)
From: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
Date: Fri, 25 Dec 2026 01:31:04 +0200
Subject: [PATCH v3 1/6] iommu/msm: look up the context master that belongs
 to the device
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261225-fix-qcom-smmu-v3-1-66f5809aaf3d@oss.qualcomm.com>
References: <20261225-fix-qcom-smmu-v3-0-66f5809aaf3d@oss.qualcomm.com>
In-Reply-To: <20261225-fix-qcom-smmu-v3-0-66f5809aaf3d@oss.qualcomm.com>
To: Robin Murphy <robin.murphy@arm.com>,
        Rob Clark <robin.clark@oss.qualcomm.com>,
        "Joerg Roedel (AMD)" <joro@8bytes.org>, Will Deacon <will@kernel.org>,
        Joerg Roedel <jroedel@suse.de>,
        Sricharan Ramabadhran <quic_srichara@quicinc.com>,
        Dmitry Baryshkov <lumag@kernel.org>,
        Abhinav Kumar <abhinav.kumar@linux.dev>,
        Jessica Zhang <jesszhan0024@gmail.com>, Sean Paul <sean@poorly.run>,
        Marijn Suijten <marijn.suijten@somainline.org>,
        David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>,
        Heiko Stuebner <heiko@sntech.de>
Cc: iommu@lists.linux.dev, linux-arm-msm@vger.kernel.org,
        linux-kernel@vger.kernel.org, dri-devel@lists.freedesktop.org,
        freedreno@lists.freedesktop.org, linux-arm-kernel@lists.infradead.org,
        linux-rockchip@lists.infradead.org
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=5556;
 i=dmitry.baryshkov@oss.qualcomm.com; h=from:subject:message-id;
 bh=CZMwT/fJ1uw7abJRTt4SkBtwcKEnmz32ctKm2eHyeJ4=;
 b=owGbwMvMwMXYbdNlx6SpcZXxtFoSQ7buaodPawXMPW0q8oKn/NDMZ1YvWjOneuKtxTduvIxbO
 ufVvOeOnYzGLAyMXAyyYoosPgUtU2M2JYd92DG1HmYQKxPIFAYuTgGYCPcv9n8mv13Kf9f8d9H8
 nnhV5GHOod7o7isPPazr/ELer+/I8+7ruhjf4rO5tL73t1cIS8yKP5c2XO6bEeI29cfzkOizgaZ
 hRZmbLE6yGS1PrFhTGeqwUazvkbPAg6qQbVFls2deVjhQcuHI9cw77w4X/brMdc/LOJExzrm6fe
 4m3Z4MptVrz20zOdL2I/DTZhdNwwU5my5fT98XfXPyg+0vVit/3B+b77lJ8+UrB+3r2nrL0thlj
 fikLL+xMT/K45DV/h2w07uo6mxBuaF18Von1VVyUTlWegy/XJdJV5qlckTkLvb9Zx7zulgquGrd
 2ptBNa8mueiF8vpkrQ5gCZnoVv1nXTqvW9CGDhnfbQG7AQ==
X-Developer-Key: i=dmitry.baryshkov@oss.qualcomm.com; a=openpgp;
 fpr=8F88381DD5C873E4AE487DA5199BF1243632046A
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjI0MDA5MyBTYWx0ZWRfX3ainywlhUDFi
 ymR2/pd8Uq9x6xoqRAIJWysZLQ7OWt73pMiZVSyujOqMV8CUmcDr+rmIubnW+1Cy2hY/4RiDzxZ
 ARNhb07HLaL3S/TuHWshh1ySOqdRqLM=
X-Authority-Analysis: v=2.4 cv=ULBIjyfy c=1 sm=1 tr=0 ts=6b2dab53 cx=c_pps
 a=qKBjSQ1v91RyAK45QCPf5w==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=gowsoOTTUOVcmtlkKump:22 a=EUspDBNiAAAA:8
 a=uOawWkO2UrFjr12J_lAA:9 a=QEXdDO2ut3YA:10 a=NFOGd7dJGGMPyQGDc5-O:22
X-Proofpoint-GUID: gC18hhcbYO1v2_zgUwVS2kITitSICkBx
X-Proofpoint-ORIG-GUID: gC18hhcbYO1v2_zgUwVS2kITitSICkBx
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjI0MDA5MyBTYWx0ZWRfX58CImQMWDS06
 lk1OZhpc9leytY2yiSUQ1oUqWt8oFeILJbJM8o4gk9dEnn49q21P+0a+ympbTo/dZ4ZCMAWcj3s
 1UNdmPZOHdwca53/9daW2lPFG0IcdOrzYkbS9kEOZXpX/7pEamC8jv5X3HhTkbV7D+wzue2toB/
 nNHJaXBkXNzQDvUIJ6HMw86cmUfbmeTqBdhFoXyPxNL8X5N7sr/rqczpCipSOtRFallibeG6cot
 hKsu4uu785BIL2J5dG+z/InyHAgSgpcE/GkrR0dQixZYb8/LXOakFEXEF/9Xhqi3wYBwtREuUU0
 kdIWmni8qtF4xIxVlMAKjUrbOYsQB3Ty4Fw5MeU+rosxRzGp8JTfJoTteGbnxtSp1HpINu0K55v
 VFnRuixwfK0uU/2MDyNHJIalYIZjQ59gpjzf+jIfpaoSSvWeLt8ET5XcvcwyhU27DtSmwJn49Ea
 MiUNDvYDuSCIkTd24rQ==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-24_06,2026-12-23_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 spamscore=0 phishscore=0 clxscore=1015 adultscore=0 lowpriorityscore=0
 bulkscore=0 priorityscore=1501 suspectscore=0 malwarescore=0 impostorscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612240093
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261224_153132_839077_87E25211 
X-CRM114-Status: GOOD (  23.83  )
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
X-Spam-Status: No, score=-20.2 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

find_iommu_for_dev() and msm_iommu_attach_dev() locate the master
describing a device on an IOMMU by taking the first entry of that
IOMMU's ctx_list and comparing its of_node:

	list_for_each_entry(iommu, &qcom_iommu_devices, dev_node) {
		master = list_first_entry(&iommu->ctx_list,
					  struct msm_iommu_ctx_dev,
					  list);
		if (master->of_node == dev->of_node) {

Both loops visit every registered IOMMU, and an IOMMU whose ->of_xlate()
has not run yet carries an empty ctx_list. list_first_entry() on it
returns a pointer computed from the list head, so master->of_node is an
out-of-bounds read of whatever follows struct msm_iommu_dev. apq8064
describes ten IOMMU instances and only a few of them ever get a client,
so the very first probe_device() walks past the end of the others.

The first entry is also the only one ever considered, so an IOMMU that
serves more than one device can only match the master that happens to
sit at the head of its list. The attach path then compounds this: once
the head matches, it iterates the whole ctx_list and programs every
master on that IOMMU with the domain of the device being attached, and
the identity path resets every master's context bank when a single
device detaches.

Add find_master_for_dev(), which walks an IOMMU's ctx_list for the
master whose of_node matches, and use it in all three places. An IOMMU
with no master for the device is skipped instead of being probed through
a bogus pointer, and attach and detach touch only the context bank that
belongs to the device.

Fixes: 109bd48ea2e1 ("iommu/msm: Add DT adaptation")
Fixes: 42df43b36163 ("iommu/msm: Make use of iommu_device_register interface")
Signed-off-by: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
---
 drivers/iommu/msm_iommu.c | 91 +++++++++++++++++++++++++----------------------
 1 file changed, 48 insertions(+), 43 deletions(-)

diff --git a/drivers/iommu/msm_iommu.c b/drivers/iommu/msm_iommu.c
index 4e73e5d6c40d..3c5e3e4f738d 100644
--- a/drivers/iommu/msm_iommu.c
+++ b/drivers/iommu/msm_iommu.c
@@ -359,22 +359,28 @@ static int msm_iommu_domain_config(struct msm_priv *priv)
 }
 
 /* Must be called under msm_iommu_lock */
-static struct msm_iommu_dev *find_iommu_for_dev(struct device *dev)
+static struct msm_iommu_ctx_dev *find_master_for_dev(struct msm_iommu_dev *iommu,
+						     struct device *dev)
 {
-	struct msm_iommu_dev *iommu, *ret = NULL;
 	struct msm_iommu_ctx_dev *master;
 
-	list_for_each_entry(iommu, &qcom_iommu_devices, dev_node) {
-		master = list_first_entry(&iommu->ctx_list,
-					  struct msm_iommu_ctx_dev,
-					  list);
-		if (master->of_node == dev->of_node) {
-			ret = iommu;
-			break;
-		}
-	}
+	list_for_each_entry(master, &iommu->ctx_list, list)
+		if (master->of_node == dev->of_node)
+			return master;
 
-	return ret;
+	return NULL;
+}
+
+/* Must be called under msm_iommu_lock */
+static struct msm_iommu_dev *find_iommu_for_dev(struct device *dev)
+{
+	struct msm_iommu_dev *iommu;
+
+	list_for_each_entry(iommu, &qcom_iommu_devices, dev_node)
+		if (find_master_for_dev(iommu, dev))
+			return iommu;
+
+	return NULL;
 }
 
 static struct iommu_device *msm_iommu_probe_device(struct device *dev)
@@ -406,34 +412,31 @@ static int msm_iommu_attach_dev(struct iommu_domain *domain, struct device *dev,
 
 	spin_lock_irqsave(&msm_iommu_lock, flags);
 	list_for_each_entry(iommu, &qcom_iommu_devices, dev_node) {
-		master = list_first_entry(&iommu->ctx_list,
-					  struct msm_iommu_ctx_dev,
-					  list);
-		if (master->of_node == dev->of_node) {
-			ret = __enable_clocks(iommu);
-			if (ret)
-				goto fail;
-
-			list_for_each_entry(master, &iommu->ctx_list, list) {
-				if (master->num) {
-					dev_err(dev, "domain already attached");
-					ret = -EEXIST;
-					goto fail;
-				}
-				master->num =
-					msm_iommu_alloc_ctx(iommu->context_map,
-							    0, iommu->ncb);
-				if (IS_ERR_VALUE(master->num)) {
-					ret = -ENODEV;
-					goto fail;
-				}
-				config_mids(iommu, master);
-				__program_context(iommu->base, master->num,
-						  priv);
-			}
-			__disable_clocks(iommu);
-			list_add(&iommu->dom_node, &priv->list_attached);
+		master = find_master_for_dev(iommu, dev);
+		if (!master)
+			continue;
+
+		ret = __enable_clocks(iommu);
+		if (ret)
+			goto fail;
+
+		if (master->num) {
+			dev_err(dev, "domain already attached");
+			ret = -EEXIST;
+			goto fail;
 		}
+
+		master->num = msm_iommu_alloc_ctx(iommu->context_map,
+						  0, iommu->ncb);
+		if (IS_ERR_VALUE(master->num)) {
+			ret = -ENODEV;
+			goto fail;
+		}
+
+		config_mids(iommu, master);
+		__program_context(iommu->base, master->num, priv);
+		__disable_clocks(iommu);
+		list_add(&iommu->dom_node, &priv->list_attached);
 	}
 
 fail:
@@ -460,14 +463,16 @@ static int msm_iommu_identity_attach(struct iommu_domain *identity_domain,
 
 	spin_lock_irqsave(&msm_iommu_lock, flags);
 	list_for_each_entry(iommu, &priv->list_attached, dom_node) {
+		master = find_master_for_dev(iommu, dev);
+		if (!master)
+			continue;
+
 		ret = __enable_clocks(iommu);
 		if (ret)
 			goto fail;
 
-		list_for_each_entry(master, &iommu->ctx_list, list) {
-			msm_iommu_free_ctx(iommu->context_map, master->num);
-			__reset_context(iommu->base, master->num);
-		}
+		msm_iommu_free_ctx(iommu->context_map, master->num);
+		__reset_context(iommu->base, master->num);
 		__disable_clocks(iommu);
 	}
 fail:

-- 
2.47.3


