Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7582D606A322
	for <linux-arm-kernel@archiver.kernel.org>; Thu,  3 Dec 2026 09:49:06 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=n1EV10lu;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=SQaZkcMc;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=LJMsuPt+
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:In-Reply-To:
	Content-Transfer-Encoding:Content-Type:MIME-Version:References:Message-ID:
	Subject:Cc:To:From:Date:Reply-To:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=4kQSoTKXQMZgQuU8SycHkx1p3QEj9+rogeaPyAp1lk8=; b=n1EV10lunOOludwDK4okspZxv/
	+Fnq9tPFjNTUBIuVfWoZ9KyZgpZiNprEzzi0w6NzGFpyLJoY1s+WMaR1qYefSh7MClhXRxtpOxbS8
	T0sN8payf5IKj6b5nLDObP9v0F7FORQ3OPPh5F9t5i+EGk5s1aJ0ts6LHOaa+EsE1svVhMM7VnE5C
	MkrhNLHErukIB5Zlpay/Nu1Yam/wFFsn1jHZU24NPHbhM4ESv3ffqmhnlnj5zu2LYyTfpeLiRXJiN
	hDEsc8DXUIXZD5IQKJ+zskbeYNJX4Y6WXHuTjrmaexGx4BObbG0YRkrqqAetzH+cGV6i3seW2+CTP
	+0kXYEdA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZ3Qy-0000000E3NR-0LQg;
	Thu, 03 Dec 2026 09:49:00 +0000
Received: from mx0a-0031df01.pphosted.com ([205.220.168.131])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZ3Qq-0000000E3Lt-30el
	for linux-arm-kernel@lists.infradead.org;
	Thu, 03 Dec 2026 09:48:58 +0000
Received: from pps.filterd (m0279866.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B36juCG2205452
	for <linux-arm-kernel@lists.infradead.org>; Thu, 3 Dec 2026 09:48:52 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	4kQSoTKXQMZgQuU8SycHkx1p3QEj9+rogeaPyAp1lk8=; b=SQaZkcMcnnSP7TSg
	GaXJT2OfkiDzDvLDKLSO75xJDtq3HSoC5DPyewcau71xkpM/lFOMgYtrqLGvnu6p
	11UYijG2f/rLPbXyBONxT+w2IkD4jJ9CM8FnSBuVEO8VQ1qaQzWAZQ16mf2sidJt
	/3YvpZhWfKaG/E+6zkGIIm8n9qe51oZdqzImC3EkHhKaAWi8yBQtKRk+zepgfA9o
	I3EpEMctQM7+6JHkGhspWmTjnZh7yyAM6GmVDxjETCyRSM+4/DifoeBueIC05o0l
	Qc6v2Fcnu4G0lfWmjwrpOzuE02CQr57+MJcMHO3RjENE6QWSL2T2vgHMN0qrw1VG
	4+Jvdg==
Received: from mail-oo1-f70.google.com (mail-oo1-f70.google.com [209.85.161.70])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jb28g93nc-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-kernel@lists.infradead.org>; Thu, 03 Dec 2026 09:48:51 +0000 (GMT)
Received: by mail-oo1-f70.google.com with SMTP id 006d021491bc7-71be386bb06so785613eaf.1
        for <linux-arm-kernel@lists.infradead.org>; Thu, 03 Dec 2026 01:48:51 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796291331; x=1796896131; darn=lists.infradead.org;
        h=in-reply-to:content-transfer-encoding:content-disposition
         :content-type:mime-version:references:message-id:subject:cc:to:from
         :date:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=4kQSoTKXQMZgQuU8SycHkx1p3QEj9+rogeaPyAp1lk8=;
        b=LJMsuPt+BdNMcXt7zADTvGKWKYiQs/VdhwGyFzwaEVAPccr4Vhys0R7JixXyNqhBlz
         +Ym8+ydMnMv/CnqwDPTwQtX9wjf37b0QGECj3T7sms7euQBSAthh5O2xYxfcATdDMpEb
         YhcDwsa5yggX2oP9qqsI38LfbAjuzXI56Q2TmJUJPvXwAwiYQjh2KgDbLqJB/ing2oR8
         YoPHhGfJfNp3XXNwGj/GuL5Mqn6eHIU9oXVG2LBrxytEl0eFbzHuZcHm486S4eZOUpkG
         IbBIpwN8vnEQXHvOJOqah+Y8HL8QWwZW/hKPcCin8hIwFb8VeOlAVqcagh9IUwEL6uBq
         hdiQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796291331; x=1796896131;
        h=in-reply-to:content-transfer-encoding:content-disposition
         :content-type:mime-version:references:message-id:subject:cc:to:from
         :date:x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=4kQSoTKXQMZgQuU8SycHkx1p3QEj9+rogeaPyAp1lk8=;
        b=0ohzUWcBMOrB/7f4ymfBRrUcM6jelRUEAGBB65/Es7tSjPyjGtEtRumapBI7lUgjLW
         KTRWLpRs165t0uKWPmcmcfKf49Vg6HFz0AEhq6Nxwer+vdEGy+zKFI2Wc8HFgQRg6dlr
         miTp/hArmxPlI11iJLTdgVKxVKuIn12tmP3SLnbBb62sz33dCxN5suSJzz2mkCBn5qKA
         eexwTb3KR5ODcEpRloW5f918o2PUQBrG3pYo9bB/J2ZAmvlqQq4MkFUW287hf72G6Vmb
         j+OGRQz+8UUC3SgTcxblmQF42Iy8vcG372iGofyIMjN41qumM+eTbf3O4lXOvNJ9gQ8T
         eAxA==
X-Forwarded-Encrypted: i=1; AL+hErEvTszHyyztUhuKIyzW+iOFOvdgIJVfzZMcpwDjDXolz5DYWhoSLcWTmM5FHKG+Bm52UsXfsqv+F2QkqAz5wKf0@lists.infradead.org
X-Gm-Message-State: APuU4Z84Wgn4xaFBzuGe+3KvqMKmU9CKNI/cWVy+2VwjVTRwoeXjB+in
	Kfax5EmL+a4D31rUQm8J3EQyyCSKpgoEgbIQpL3lSkZCwdVyl+CxR/HbCqrl/YH3wvaFM0GMPQv
	5gidKyJu6FcAFcr9twgGBPRueQeeuaf/pqaSg72Uvl5resKsMSAmOh7dOLpNR2ns078wPUYFbPs
	olaA==
X-Gm-Gg: AZFdTZfjW1Z9MPZT7bhLxd9lRpdfulcCh0EmlE29Tiq84rkYj5OWjqvhEaM9d8punA/
	qVEprESfc1nqhWVtBzeqBbKoU1lbsz1WfM4yG+Ii5aBWYepqYUX4FIQqz7QF/tGLBxh+OmoG7Nn
	7vDm3D3HpOX7KTex7vR1oXtxEQO6ZErDy4bYhdRcvbqcamvLV+roJUcJLGY9cjPxoC6T7kWIlrE
	/i+taoO0a2IDB8WQC6YcJtHdn9OUQKwbc7nMPby3P/HLdb1lJYNdEDzYSTYsBMzPyVw9xSm+2wL
	sSDugRM4tv8zDh0Gr4TqOiBYMKbhZm9aZ74eYuHSRvtroYIJ6Cs4yp/kf+DEk6DGDyMPst1CItl
	2GFXmXI3DANab33QyloTNIlKSXdfaegCOkDXvzUWn2VPeqryY5zBfTFmvV9nPRhOesBEsi60PWn
	nB9sI5PK315gOfBTUtkA==
X-Received: by 2002:a05:6820:80a:b0:71b:81a5:8bad with SMTP id 006d021491bc7-71b81a590dbmr23836193eaf.87.1796291331025;
        Thu, 03 Dec 2026 01:48:51 -0800 (PST)
X-Received: by 2002:a05:6820:80a:b0:71b:81a5:8bad with SMTP id 006d021491bc7-71b81a590dbmr23836006eaf.87.1796291323092;
        Thu, 03 Dec 2026 01:48:43 -0800 (PST)
Received: from hu-qianyu-lv.qualcomm.com (Global_NAT1.qualcomm.com. [129.46.96.20])
        by smtp.gmail.com with ESMTPSA id 46e09a7af769-8631682200esm30784666a34.2.2026.12.03.01.48.41
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 03 Dec 2026 01:48:42 -0800 (PST)
Date: Thu, 3 Dec 2026 01:48:39 -0800
From: Qiang Yu <qiang.yu@oss.qualcomm.com>
To: Paul Cercueil <paul.cercueil@bootlin.com>
Cc: Lukas Wunner <lukas@wunner.de>, Will Deacon <will@kernel.org>,
        Lorenzo Pieralisi <lpieralisi@kernel.org>,
        Krzysztof Wilczy??ski <kwilczynski@kernel.org>,
        Manivannan Sadhasivam <mani@kernel.org>, Rob Herring <robh@kernel.org>,
        Bjorn Helgaas <bhelgaas@google.com>,
        Nirmal Patel <nirmal.patel@linux.intel.com>,
        Jonathan Derrick <jonathan.derrick@linux.dev>,
        Frank Li <Frank.Li@nxp.com>,
        Manivannan Sadhasivam <manivannan.sadhasivam@oss.qualcomm.com>,
        linux-pci@vger.kernel.org, linux-arm-kernel@lists.infradead.org,
        linux-kernel@vger.kernel.org,
        Thomas Petazzoni <thomas.petazzoni@bootlin.com>
Subject: Re: [PATCH RFC v2] PCI: pciehp: Fix AB-BA deadlocks between
 reset_lock, pci_rescan_remove_lock and pci_slot_mutex
Message-ID: <axE69w6N+lIfM0wZ@hu-qianyu-lv.qualcomm.com>
References: <20261126-fix_deadlock_1126-v2-1-c0ed50bc7b04@oss.qualcomm.com>
 <awyT2eWWL12bLxcH@wunner.de>
 <237a9b5170ecbda43074cfb07b3eb04458dc1b9d.camel@bootlin.com>
 <aw6clF7BdEESiMHc@wunner.de>
 <4c2839a6fb889d0b66d6b6da03a74bce85849ab6.camel@bootlin.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=iso-8859-1
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <4c2839a6fb889d0b66d6b6da03a74bce85849ab6.camel@bootlin.com>
X-Proofpoint-ORIG-GUID: uCZKR9AF9DBvA2Zn-F2Vk2TI7WWntERl
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAzMDAzOCBTYWx0ZWRfX/zivFPi8AZTE
 +TQewVuY+uJwab/KUIl9/wx2Nv14v7IVuyXA+DdkIGtdYSdFGl8C1ZuSdSkSdcK9oQ4053dNvRq
 gNlcWANU7Gxdic9KNVZk+/c/vJgfrMLUhDL3Gcsk350272U+9/XWotfFAaBx9EBO30EBjqb8gT8
 u41GmjbAqanrX61uzAHdGiOpFWaG4Y2PdcItkoEiKvckxGv86ZHJbgn23cyPJJG5PUjIn+aXBGK
 vCIubON2aZxt/WkpRQtriPwe4pvDUfFxGWH+G5t8WAKAEqjbIhOCUfrNVtj3KyZeKayk162vAuo
 XZ6X2EeIRsNVfqu0hBzMB4dod8BFd6u+cGdmpzJmzTxYbAYqbxenls1RrfINfyMwSs+jcZC6uRr
 QWiruXZrPwmeHL2h4bgUy5KFqgEEOGJ6o688j0uuXUvgNi3AhXq2wIxu6VD+IFFiHj7rMJIm+dM
 5VLYTCFSVOXkrstFUeg==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAzMDAzOCBTYWx0ZWRfXxomUpNeQjBnE
 /1loeP5kijW0lekEmLAZ9GkzqKzjm6QfJCJBxjCgPUnrwv4nHZ9URs9ra55rx1LWpj5OO9Vxgin
 Cd3AUzERtnSQhJYCSNgbT9b3L8bxoeE=
X-Proofpoint-GUID: uCZKR9AF9DBvA2Zn-F2Vk2TI7WWntERl
X-Authority-Analysis: v=2.4 cv=Za+IpcVA c=1 sm=1 tr=0 ts=6b113b04 cx=c_pps
 a=lkkFf9KBb43tY3aOjL++dA==:117 a=ouPCqIW2jiPt+lZRy3xVPw==:17
 a=8nJEP1OIZ-IA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=YMgV9FUhrdKAYTUUvYB2:22
 a=VwQbUJbxAAAA:8 a=EUspDBNiAAAA:8 a=4xUZYcEH8nrxTIL8ZX4A:9 a=3ZKOabzyN94A:10
 a=wPNLvfGTeEIA:10 a=k4UEASGLJojhI9HsvVT1:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-03_02,2026-12-02_07,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 phishscore=0 spamscore=0 bulkscore=0 clxscore=1015
 impostorscore=0 priorityscore=1501 lowpriorityscore=0 malwarescore=0
 adultscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2611040001
 definitions=main-2612030038
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261203_014855_895258_1C853FF0 
X-CRM114-Status: GOOD (  33.81  )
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
X-Spam-Status: No, score=-5.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Tue, Dec 01, 2026 at 11:50:15AM +0100, Paul Cercueil wrote:
> Le mardi 01 décembre 2026 à 11:08 +0100, Lukas Wunner a écrit :
> > On Tue, Dec 01, 2026 at 10:08:18AM +0100, Paul Cercueil wrote:
> > > Le dimanche 29 novembre 2026 à 22:06 +0100, Lukas Wunner a écrit :
> > > > Why is it necessary to lock rescan/remove for a reset?
> > > > This looks wrong.  I suggest removing pci_lock_rescan_remove()
> > > > from pci_host_reset_root_port().
> > > 
> > > Manivannan said in the v7's cover letter:
> > > https://lore.kernel.org/linux-pci/20260310-pci-port-reset-v7-0-9dd00ccc25ab@oss.qualcomm.com/
> > > 
> > > "Added pci_{lock/unlock}_rescan_remove() to guard pci_bus_error_reset() as
> > > the
> > > device could be removed in-between due to Native hotplug interrupt."
> > > 
> > > On the pciehp side,
> > > 
> > > pciehp_unconfigure_device()
> > >   pci_lock_rescan_remove()
> > >   pci_stop_and_remove_bus_device()
> > >     pci_remove_bus_device()
> > >       pci_destroy_dev()
> > > 
> > > So if you don't get the unscan lock in the reset path, which can happen in
> > > parallel, you risk a use-after-free.
> > 
> > The proper approach to avoid a use after free is to acquire a reference
> > on the pci_dev which is at risk of being removed in parallel.
> > 
> > E.g. in drivers/pci/pcie/aer.c, add_error_device() acquires a reference
> > on the error-reporting device and that reference is released in
> > aer_process_err_devices().
> > 
> > It's unclear to me which device you expect to be removed in parallel:
> > The Root Port?  That can't happen via pciehp.  The Root Port sits at
> > the top of the hierarchy, there's no hotplug-capable port above it
> > which pciehp could bind to.
> > 
> > I guess the Root Port could be removed if the user exercises the "remove"
> > attribute in sysfs.  But again, the right way to protect against that is
> > to acquire a reference on the Root Port.
> 
> Yes, I agree. I was just trying to show why the pci_lock_rescan_remove() was
> used there, I am not arguing that it was the best solution.
> 
> > But maybe I'm missing something and you want to protect a different device
> > than the Root Port against removal?
> > 
> > I've gone through the review feedback to v6 of Mani's series and I don't
> > see anyone reporting a use-after-free, so it's unclear to me why the
> > pci_lock_rescan_remove() was added in v7.
> 
> I'll send a patch to change it to a reference grab.
>

Add a reference alone doesn't cover the traversal: pci_destroy_dev() does
list_del(&dev->bus_list), poisoning the field list_for_each_entry()
follows to advance.  So the iterator can still land on LIST_POISON1 with
every pci_dev pinned.

None of the walks in the reset paths holds pci_bus_sem, eg. __pci_bus_lock
and pci_bus_resettable.

- Qiang Yu

