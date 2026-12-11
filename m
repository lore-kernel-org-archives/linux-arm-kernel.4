Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9D23F606A31D
	for <linux-arm-kernel@archiver.kernel.org>; Fri, 11 Dec 2026 17:33:41 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=MtSPdRg0;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=fqMriXwI;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=WqyzJ4TZ
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:MIME-Version:References:In-Reply-To:Message-ID:Subject:Cc:To:
	From:Date:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=/dcaADzFM0K6kr7IY7xo5KbsbtLP+ldQscpKaETBA5A=; b=MtSPdRg0QlY7fx
	Uoh0hbPMYswYuMuFDUeLoSi3hfWZNWGDfBO6B2HfNAAxOCX7DQT/Xoy7r19oZvcitH9r+mEIpIMm+
	iPPZtuwUIXe7mF6Oi7RDskn8TQTjg4Q3rQg/LL1V5cOoJbl0158MyvKh8Lt9htE0tMI/qhePiwATJ
	hsKLH2panOgjeDoPTMOLigMfR5reccCHT/1YvuD//IcjGPnV+Lx2Ote5ZdO/B4mXnQRnKs/Y9VjpW
	1S35qoO94LVui65bMgqVVcX5187ev+IOj8Le0gesfyqUsA2yaBx0lTdiNBXxMTwcOd/Q6mjQB1D10
	BAWFGwNXbk/bFV4DPUJQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xc4Ux-00000001Toz-2HCw;
	Fri, 11 Dec 2026 17:33:35 +0000
Received: from mx0a-0031df01.pphosted.com ([205.220.168.131])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xc4Uv-00000001ToW-3RGP
	for linux-arm-kernel@lists.infradead.org;
	Fri, 11 Dec 2026 17:33:34 +0000
Received: from pps.filterd (m0279863.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BBGulhm298546
	for <linux-arm-kernel@lists.infradead.org>; Fri, 11 Dec 2026 17:33:33 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	/dcaADzFM0K6kr7IY7xo5KbsbtLP+ldQscpKaETBA5A=; b=fqMriXwILKsn5XBH
	yL06duT2MKdBPpkSsRXaj1oEqm7rb9sFFNuNWbe1VUS1U9th02s5Z0tOwIDu43M8
	XXpi4EGXwgJs7P4toobz6i0oODpZGA30fM2xbOQePf3zx7CvqdijvB2th3cGHdbn
	S2rrEQys7WQlbeOW8VhoiJJyArG0x8SS4ip3WfstvpC5MxNz6iEdH64B9C76uw7t
	mjX8KWnYcZikOrzHZ8GQ8U3BdbftUsNff6aTEP0QalfK33XvrciXCV6iT3smAUEV
	IC+becVLrzPY98cIPMiFmH3GdBaB8FpeIQCtKKWo/UUp3rVVHLGIdv/K0tsiL2t7
	RHO8Iw==
Received: from mail-dy1-f198.google.com (mail-dy1-f198.google.com [74.125.82.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jg5xbbr0r-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-kernel@lists.infradead.org>; Fri, 11 Dec 2026 17:33:32 +0000 (GMT)
Received: by mail-dy1-f198.google.com with SMTP id 5a478bee46e88-383ec96a7deso1769035eec.1
        for <linux-arm-kernel@lists.infradead.org>; Fri, 11 Dec 2026 09:33:32 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797010412; x=1797615212; darn=lists.infradead.org;
        h=content-transfer-encoding:content-type:mime-version:organization
         :references:in-reply-to:message-id:subject:cc:to:from:date:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=/dcaADzFM0K6kr7IY7xo5KbsbtLP+ldQscpKaETBA5A=;
        b=WqyzJ4TZBANjdpe4sT8AYVABqbG8tkwdjyUzr11sAmMAO7xlTyakY+rWj+kgtYSYRz
         2XR9gr/p+IwpdbKi6muMEsiK9BiqFfWduxVQmoL+UB9t+cVNL9ss5BHaT6WXE8qqMR/4
         uWJSOnA+Mq9I6MuI285JV4sL2/WgD6j4LtmpNdDBIu28jMu7DWUuDod7YDHOytcBZH7T
         rPKsyvnSAXhxAKyJzImGxLB3AxaikczUYY1hdxPdD2IgZh1bZUoSDflv058MMJurPv2P
         vv6jT5Kt852h05u9TMSByjdKzItol8DxDOE4qy9w5T8qfDFA3jfquCiDkAtJ/5Wez+MJ
         4Pww==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797010412; x=1797615212;
        h=content-transfer-encoding:content-type:mime-version:organization
         :references:in-reply-to:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=/dcaADzFM0K6kr7IY7xo5KbsbtLP+ldQscpKaETBA5A=;
        b=YTQ/ytByPyt4WXZRRW/4Kw/F609BOXrhhdb3KxiNQh4kCSD/kS31fJgxkDjThKsASn
         QkNx9Zs1/uDC4mBBZQS8lRcatJFHWHxkZYiie6qTNfMqW97uiWrbt5JoeW3pLw7xbmZn
         yZnj1Kc673jzC/fjpT5XL/ncsvznuS348TrRBGwCKs4ICsVOQjpwbkVgrIg6rUaNSIXc
         lzsDCDt8jc3pDo6I8fDyHSdl3ihtfBT40nVTPnE6gnZVEPbN3RbFMJfTG8MBPQL0Psdo
         vmarfrS4MnAjXUX+uWk+hDPdR9OlE3c8CF1b8CoJiFkWLUEo+GVW1UOY4bpsOJ9PkUkK
         ZVIA==
X-Forwarded-Encrypted: i=1; AL+hErHDIG6hsvvbXLHzWJlryLlftfD7Gbq/T+jxw231TOCpcbfLTjWSDMrzOOW59GBtBak1KRQjlLrH1KJdBWSXuc+a@lists.infradead.org
X-Gm-Message-State: APuU4Z/J0LpR3KdjM7r3rkZTlcFcnRArGcWxABZKR0fu9GEej26twMk0
	0SOSRb0Q7DmEfKrJGgWdCLgWd4lRgbLls8lEyGlbETiM/TgZhnwmv6p7ejSB8rDzwkoN1ukn724
	S5AYXfY7qkcJcahCiSRyVPc8Y4TlPluAOmTB4M8mp6YAir1c3Wl6xstfSIsUQ4SIfIDZhvMPeAp
	w+cA==
X-Gm-Gg: AZFdTZfQwLsLQiWs/7Jz1d1/0u1jku0Juq0nXzKaeUj0QtRH+6rWJxdvbhmlStJZ28J
	LTvwY7S7TV657D/T51Xr7BGv3xi+o2BCFhiZeS+i3tkjJjqXo6U6gawwmu4+pamo5tB0qOv/aan
	ReFQLZ+8Z3cKNIL4gVLtTssvXgNECJbV3mQOisBbO4aN1rCbw15OdLFafn85YClo0OOjvxgURzW
	8/FzkRWy38snFUXDOzq7JMVdGQhCLEfZobFLolYo4SlRAUt40kqwSltzPBd6Gpiy2Tn+Fsdj2lk
	2/oc7lvcnp/RSXvYmRp6g1HCL0ryUSM5MD/3m0yI++k5HvlsnWh/H0iwBJY0Fuh1pzaSf+alNLQ
	8tOCYroD4nJOohEEbj9iP7ME4KoYLDcLfaiCv7C03Wf3aCx+L2EvuGowLRgCz7Wo927mVKfYyRA
	==
X-Received: by 2002:a05:701b:42c4:20b0:1b3:af3a:e78f with SMTP id a92af1059eb24-1b614e010e1mr2737188c88.27.1797010412081;
        Fri, 11 Dec 2026 09:33:32 -0800 (PST)
X-Received: by 2002:a05:701b:42c4:20b0:1b3:af3a:e78f with SMTP id a92af1059eb24-1b614e010e1mr2737164c88.27.1797010411565;
        Fri, 11 Dec 2026 09:33:31 -0800 (PST)
Received: from localhost ([50.35.35.18])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b618c3c391sm6839356c88.14.2026.12.11.09.33.29
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 11 Dec 2026 09:33:31 -0800 (PST)
Date: Fri, 11 Dec 2026 09:33:27 -0800
From: Jonathan Cameron <jonathan.cameron@oss.qualcomm.com>
To: "Aneesh Kumar K.V (Arm)" <aneesh.kumar@kernel.org>
Cc: linux-coco@lists.linux.dev, Alex Williamson <alex@shazbot.org>,
        Alexey
 Kardashevskiy <aik@amd.com>,
        Bjorn Helgaas <bhelgaas@google.com>,
        Catalin
 Marinas <catalin.marinas@arm.com>,
        Jacob Pan
 <jacob.pan@linux.microsoft.com>,
        Jason Gunthorpe <jgg@ziepe.ca>, Joerg
 Roedel <joro@8bytes.org>,
        Jonathan Cameron <jic23@kernel.org>,
        Jonathan
 Hunter <jonathanh@nvidia.com>,
        Kevin Tian <kevin.tian@intel.com>, Krishna
 Reddy <vdumpa@nvidia.com>,
        Lukas Wunner <lukas@wunner.de>, Nicolin Chen
 <nicolinc@nvidia.com>,
        Robin Murphy <robin.murphy@arm.com>,
        Samuel Ortiz
 <sameo@rivosinc.com>,
        Shameer Kolothum
 <shameerali.kolothum.thodi@huawei.com>,
        Steven Price
 <steven.price@arm.com>,
        Suravee Suthikulpanit
 <suravee.suthikulpanit@amd.com>,
        Suzuki K Poulose <suzuki.poulose@arm.com>,
        Thierry Reding <thierry.reding@kernel.org>,
        Vasant Hegde
 <vasant.hegde@amd.com>, Will Deacon <will@kernel.org>,
        Xu Yilun
 <yilun.xu@linux.intel.com>,
        Ashish Kalra <ashish.kalra@amd.com>,
        Herbert Xu
 <herbert@gondor.apana.org.au>,
        Jonathan Cameron
 <jonathan.cameron@huawei.com>,
        Tom Lendacky <thomas.lendacky@amd.com>, kvm@vger.kernel.org,
        iommu@lists.linux.dev, linux-arm-kernel@lists.infradead.org,
        linux-pci@vger.kernel.org, linux-tegra@vger.kernel.org,
        patches@lists.linux.dev
Subject: Re: [PATCH v10 10/18] PCI/TSM: Add helpers to prevent disconnect
 while in use
Message-ID: <20261211093327.0000346f@oss.qualcomm.com>
In-Reply-To: <20261125081121.379481-11-aneesh.kumar@kernel.org>
References: <20261125081121.379481-1-aneesh.kumar@kernel.org>
	<20261125081121.379481-11-aneesh.kumar@kernel.org>
Organization: Qualcomm
X-Mailer: Claws Mail 4.4.0 (GTK 3.24.51; x86_64-w64-mingw32)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=US-ASCII
Content-Transfer-Encoding: 7bit
X-Proofpoint-ORIG-GUID: RBwfo9TDmuSEn3SGT3s6qMgQYmaAe6b4
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjExMDA2OSBTYWx0ZWRfX8iDrI84E9Vpj
 +dYzMl7Gtom8RUBdUWC1xbatoh5VfbVqZSqllF0DXS6ZiGqR+GVAPGTgjkn0Dbr6bNje4tHfNYX
 8vR3JDVRrNbizj7MdfnmPw9v4mfXuOyowcOrx8NCZrOCuf1rF4zXvWnr1IRoNcaivI3YSgOOQJV
 0mwNrgoS6d6QhXwUMPvMINLUFE0zIL1PbAJ08XcHcRLiwTcm/gPnJoA872nOt8K2POF4EkTXHFm
 4+LJQL52WzD1ipAbq4i33YNpJjXlSUELxY0VQnKNG9bJT857tvRo0WndM0i/NeNn4q7bZlNse06
 4J/LGrvRB6o7QmQ3ZXX6BuTa48KHFf0s4s2Z6mwbrY71sdGbGnNoQggZYtN2NHy73+YPXNAJ2+U
 X5lOKRA4kU+IGrCil2FOukfAdkHK1W93dNbo5sal395wxfSz3iW0mzCBffLqkxCzUg+IY8C+Cyt
 QsWuOhAoo73NKBxKkxA==
X-Proofpoint-GUID: RBwfo9TDmuSEn3SGT3s6qMgQYmaAe6b4
X-Authority-Analysis: v=2.4 cv=LLPz05W9 c=1 sm=1 tr=0 ts=6b1c33ec cx=c_pps
 a=wEP8DlPgTf/vqF+yE6f9lg==:117 a=ucCbU8Wrat84Z2cCMeoi0g==:17
 a=kj9zAlcOel0A:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=yOCtJkima9RkubShWh1s:22
 a=FjBJzdB_s8kSv88HrT0A:9 a=CjuIK1q_8ugA:10 a=bBxd6f-gb0O0v-kibOvt:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjExMDA2OSBTYWx0ZWRfXy090q7PPSrks
 jEsLVBAPBOc1IP7QZkojzQ28OWVdo9JQuEL9dPAiBHJqb7AjP7N8dc7QNGjb0KG8hoD7vlOZb5r
 M8C8/eucZnwd6Oy/jpVpkKdfQ3BASQs=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-11_04,2026-12-11_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 lowpriorityscore=0 adultscore=0 malwarescore=0 suspectscore=0
 priorityscore=1501 phishscore=0 impostorscore=0 spamscore=0 bulkscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612110069
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261211_093333_867682_534FF05C 
X-CRM114-Status: GOOD (  20.06  )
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
X-Spam-Status: No, score=-13.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS,USER_AGENT_SANE_2 autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1


> diff --git a/drivers/pci/tsm.c b/drivers/pci/tsm.c
> index 1423c64dc9c8..73f16a9a78ef 100644
> --- a/drivers/pci/tsm.c
> +++ b/drivers/pci/tsm.c
> @@ -292,6 +292,51 @@ static int remove_fn(struct pci_dev *pdev, void *data)
>  	return 0;
>  }
>  
> +/**
> + * pci_tsm_context_get() - Prevent disconnect of a device's PF0 TSM connection
> + * @pdev: PCI function whose PF0 TSM connection must remain active
> + * @tsm_dev: TSM that must manage the device's connection
> + *
> + * Verify that @pdev is connected to @tsm_dev and increment the DSM user count.
> + * Each successful call requires a matching pci_tsm_context_put() for @pdev.
> + * The caller must prevent removal of @pdev until that put, for example by
> + * keeping the VFIO device open.
> + *
> + * Return: 0 on success, or a negative error code on failure.
> + */
> +int pci_tsm_context_get(struct pci_dev *pdev, struct tsm_dev *tsm_dev)
> +{
> +	struct pci_tsm_pf0 *pf0;
> +
> +	guard(rwsem_read)(&pci_tsm_rwsem);
> +	if (!pdev->tsm || !is_link_tsm(pdev->tsm->tsm_dev))
> +		return -EOPNOTSUPP;
> +
> +	/* The device must be connected to the TSM requested by the caller. */
> +	if (pdev->tsm->tsm_dev != tsm_dev)
> +		return -EXDEV;
> +
> +	pf0 = to_pci_tsm_pf0(pdev->tsm);
> +	guard(mutex)(&pf0->lock);
> +	pf0->dsm_context_users++;
> +	return 0;
> +}
> +EXPORT_SYMBOL_GPL(pci_tsm_context_get);
> +
> +void pci_tsm_context_put(struct pci_dev *pdev)
> +{
> +	struct pci_tsm_pf0 *pf0;
> +
> +	down_read(&pci_tsm_rwsem);

Trivial: Perhaps use guards in here.  Limited gain but at least
consistent with the get().

> +	pf0 = to_pci_tsm_pf0(pdev->tsm);
> +	mutex_lock(&pf0->lock);
> +	if (!WARN_ON(!pf0->dsm_context_users))
> +		pf0->dsm_context_users--;
> +	mutex_unlock(&pf0->lock);
> +	up_read(&pci_tsm_rwsem);
> +}
> +EXPORT_SYMBOL_GPL(pci_tsm_context_put);

