Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 38EBD606A320
	for <linux-arm-kernel@archiver.kernel.org>; Tue,  1 Dec 2026 15:49:08 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=RUJ5RVaq;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=SH7PSlgR
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Type:Cc:To:Subject:
	Message-ID:Date:From:In-Reply-To:References:MIME-Version:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=R7SC3lWJ9wuu3H+d2K55/FDy6GovIHQl2s6O8ASQvOk=; b=RUJ5RVaq4s6/iNar1/r3J3/fsk
	ltN7isNnjKy8nZESikDoI5HiYpm1VuLyhBFoZg2EXugAcvbmvreVL3elqLjHgQgwVjVLjeaI9vc6u
	AafCt3H4gITYyk4f7q9KrvFzuuAuQoyd/gSGwn1EoFwy0+otq6h2XFtuAkPIpzJzUBWf31o3tajQb
	jA5grGHjOy+DJfSpAklknv8WzkTzu9Vw7uHplaQJ0HqzsA61NPHyWOqLMsJDo3gDHs6oc9Ujz7w2n
	YLLLq6rqUiO7t/2rqkec4SpjU23lqFwbUUWQHZ1ouUq67KLGrSJ6X14oTnbNpDdKu4va/uQoMjhWD
	+ptNGGYw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYQ6I-00000008cRF-0nIv;
	Tue, 01 Dec 2026 15:49:02 +0000
Received: from mail-ed1-x52a.google.com ([2a00:1450:4864:20::52a])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYQ6F-00000008cQA-4Blb
	for linux-arm-kernel@lists.infradead.org;
	Tue, 01 Dec 2026 15:49:01 +0000
Received: by mail-ed1-x52a.google.com with SMTP id 4fb4d7f45d1cf-6bc0eb8c77dso2693495a12.3
        for <linux-arm-kernel@lists.infradead.org>; Tue, 01 Dec 2026 07:48:58 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796140137; cv=none;
        d=google.com; s=arc-20260327;
        b=mMU3J+/XmPkBNu8kFZgvrEE+txcyr/4qzsCZbzZ9s8BS/ek/GTcT4It+vGxP30n06P
         k8gyoPr490F5sR7woZEr9a5AHBiYvJQEwTsJuw17yjVSZyqjqyWpdwlndI5kDURPYBGG
         yYPwAzVMxrYVM1wEsxOphgrZbMseWgAbgrjp8Nf6AlH8mXa/2XyLYwnfh0SPEqE6xC+y
         iAIlVwSgQT/2FO8q1d7IbXB9+rVx6sFIfzmaoIUiB1ItAQNPzIdwo23iCOzGr6HlY9Cs
         3/US6gvYoeS2nvbkx8oSHQ0D9oDWNU2jQhrw9jJMZaVh5LKAnCFEKyOgk6lGC5biksk7
         TRDA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=R7SC3lWJ9wuu3H+d2K55/FDy6GovIHQl2s6O8ASQvOk=;
        fh=MMbUBUPQazvAaflVN4uunoaLV6+h0XcSluc1GLOGn/4=;
        b=gvN4E6Tk9y9jDTCP0G/j0+ht0TN9hpKEzX51UzAI+PVC8S2B71th4g9HFQcGEDdOHw
         j6T8QzwZUavntQoRHJeXrTPv68gbRJqFuvPYveX+lv5236zr+vqwdyVvBWn11OY2sfUu
         TMJ7D7KvMo0+XfzVAq1PfI5Djgslw1hA6FesGBegxkNA0v5yQlhfF09F2YBiMTK4mLNW
         aRodD6K7M+VttnIeeFCwm+KtuIKeawW7OTJUCPAGtFHE/qpE+vh7S6UbH9MAnKrR6DaW
         R/KaX2yLEptlOMdekU/fyZvZC3KCRKI4xj4ZkmI9zeqJVJTAhpxM7pVLwj5AXVaXb/J5
         hg5A==;
        darn=lists.infradead.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796140137; x=1796744937; darn=lists.infradead.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=R7SC3lWJ9wuu3H+d2K55/FDy6GovIHQl2s6O8ASQvOk=;
        b=SH7PSlgRH48TdLv0nvVx38YDaXF0tVyC3nfXr0VCRvtwwboK09jg4z/RCPHmBSkc0j
         E8qCgPk0EScSkDXu9voHv2tMofcQCF/OIRwsPbPInheTaBZNUmXPkvuWewhC8+XZ0aLG
         oN15eVvYdmBTEHwcTb4fbzvXRlhZq9VJhOBJm6+ozjbuegH6AjkY4Uq3GaZXBEK2EQKY
         DKRvjw3R4ueriJVj7wEorY+B2Ynx2jFjVazeIdeNl3bQvAyvu9OavCqhZ7/8Z8oJwk8H
         TVhr8Ar7k1pJ389X5NT1sGTGeMevmQ7U5hxdFLh9tBvvyr3ojZZEIf4fsI5Y9JwJEsWz
         PrbA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796140137; x=1796744937;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=R7SC3lWJ9wuu3H+d2K55/FDy6GovIHQl2s6O8ASQvOk=;
        b=QfASvLSv7rcloRwRz6pAa9zhsLtV/xg8g4YT6ivXS7VujNF6j57mnmkWL0ADArdm1f
         srVcaPcPfn8R+TG8uUvCLqPFkAIH1sK2NGCY5F9E6ve+GpyFAOMxMyIHeBF++386i/yh
         blySW6U9+lqRPipb/xTxkJY0MnFLkgDj5kySoZqQXgh1BnKcCmxWloxSE4Mip+Rv0Wof
         F8hI71+tT373G5zVI7ABKHcNNshsyTzsSfKQDlViQH2CO5Zpdxa4+QvjGu21VhSUoT+w
         D6dumVvirgm08XtC7/1Ct3Mp+NJTP0fbGUnnzIpspvcBib+VPB3OkWoAtwwD0SrcabFe
         ebhA==
X-Forwarded-Encrypted: i=1; AL+hErFPhHUF1UpQFpdHjXPlKgbm8CkMX4nRydXoagrz6tKGGAKX9+UazKZg6yZZs7bDui31pz25oXQENCszF0/J/X9s@lists.infradead.org
X-Gm-Message-State: APuU4Z9nNO92UodfjTAMOkL7stSmT+8CdoetCUrM/ow40kGiisQRGGa9
	WUFIinfXQGkf93tFH9Qd5g9dEluHjbutUUt3ZgzTZainwwodxIMpy1WOwaHD0HY2SiJoYr0PE1X
	xGQS0TqpK2WtRK28epXs4vQj43vKLpP8=
X-Gm-Gg: AZFdTZekJ+xfSnKk84/QLjp66ZN1UI4EKW6UnlYXfLAMibPTyWpHwZx2dTz1VmVHsig
	ohBD3UHHAfI9A2GhDTV50w0sn/rvqhh5JxS5IEelueTeHBl0n6M4PyyFpNVETJBjS+UMWwNhQjg
	b/OGwpPnb3qdrnVuPB67AKBWt6NIxTsweCFWZo9ct5qHil7y6eOBmpTAwSXz+09QMdRiaEJSjQ2
	8CcXNJvWWn2Ck6Ru+DTQMNbgSzwwmwadxrorNbiMK7mhPzKuqd3E/xgpfvXqzk/h+Cd7Wb24Bxn
	jr8bx8dYWky3Gp4hHIkrpyDx4QmcPIdCwu6B9wV2WqPEbn5LYj+hxxbt3B9n5BWxXv8hCNNC60h
	MW8wdP0vAmknQh2pBuqxRHSjgNwP/8iXAFX9BYanh0+P3vKv+sEFKsaat
X-Received: by 2002:aa7:db4b:0:b0:6b3:c089:5806 with SMTP id
 4fb4d7f45d1cf-6ba37c7bea7mr18823509a12.4.1796140137370; Tue, 01 Dec 2026
 07:48:57 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261119-b4-rockchip-pcie-hib-v1-1-05df24cc77e6@iav.lv>
 <CANAwSgRaHubdh8o5Zd3k5Sa_jf5fWuEuCXqbQu7gGL71MwC+8g@mail.gmail.com>
 <20261119-re-anand-rockchip-hib-rails@iav.lv> <CANAwSgSs75e6ACaP-bw_JGJ1=VrMGmvduDCx6HMhXSmLsOJddg@mail.gmail.com>
In-Reply-To: <CANAwSgSs75e6ACaP-bw_JGJ1=VrMGmvduDCx6HMhXSmLsOJddg@mail.gmail.com>
From: Anand Moon <linux.amoon@gmail.com>
Date: Tue, 1 Dec 2026 21:18:39 +0530
X-Gm-Features: Aa3M54r5Fj_kTFXof30h4-4Olweua9OHWb47UKVSSb3Cx0_If3yCoWgWm9WOlzg
Message-ID: <CANAwSgQ71TH6Y5oxsT4ztbFsZeUZ9Rt3PKSHNjcttwWdEnmCTw@mail.gmail.com>
Subject: Re: [PATCH] PCI: rockchip-host: Support hibernation with endpoints in D0
To: Igor Velkov <iav@iav.lv>
Cc: Shawn Lin <shawn.lin@rock-chips.com>, Manivannan Sadhasivam <mani@kernel.org>, 
	Lorenzo Pieralisi <lpieralisi@kernel.org>, =?UTF-8?Q?Krzysztof_Wilczy=C5=84ski?= <kwilczynski@kernel.org>, 
	Bjorn Helgaas <bhelgaas@google.com>, linux-pci@vger.kernel.org, 
	Heiko Stuebner <heiko@sntech.de>, linux-rockchip@lists.infradead.org, 
	linux-arm-kernel@lists.infradead.org, linux-kernel@vger.kernel.org, 
	Rob Herring <robh@kernel.org>
Content-Type: text/plain; charset="UTF-8"
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261201_074900_060589_1E221D5F 
X-CRM114-Status: GOOD (  27.07  )
X-Spam-Score: -1.1 (-)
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
X-Spam-Status: No, score=-6.8 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FORGED_GMAIL_RCVD,
	FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Igor.

On Thu, 19 Nov 2026 at 13:33, Anand Moon <linux.amoon@gmail.com> wrote:
>
> Hi Igor,
>
> On Thu, 19 Nov 2026 at 11:54, Igor Velkov <iav@iav.lv> wrote:
> >
> > On Thu, 19 Nov 2026, Anand Moon wrote:
> > > It looks like we aren't disabling all the PCIe regulators (0.9V, 1.8V,
> > > 3.3V, and 12V)
> > > during suspend and re-enabling them during resume.
> > > Shouldn't we power down all of them on suspend and bring them back up on resume?
> >
> > This patch keeps the rails as they are: suspend_noirq() already turns
> > off only vpcie0v9, and the other rails stay on from probe to remove.
> > The 3.3 V and 12 V rails power the endpoint; cutting them in suspend
> > loses the state that the PCI core and the endpoint driver expect to
> > keep in D3hot. Doing that would be a separate change.
> >
> Makes sense. Thanks
> I will check the disable and enable regulators to help with this issue
> and will update you.
> > --
Since we tear down the clocks and PHY on suspend, we should also assert PERST#
before cutting endpoint power and clocks, and disable all PCIe
regulators to keep
their enable reference counts balanced across suspend/resume.

Could you give this patch a try? My RK3399 dev board is currently broken,
so I can't test it myself.

$ git diff drivers/pci/controller/pcie-rockchip-host.c
diff --git a/drivers/pci/controller/pcie-rockchip-host.c
b/drivers/pci/controller/pcie-rockchip-host.c
index 5b071bdc4f90..ef5626c145d6 100644
--- a/drivers/pci/controller/pcie-rockchip-host.c
+++ b/drivers/pci/controller/pcie-rockchip-host.c
@@ -841,6 +841,16 @@ static int rockchip_pcie_wait_l2(struct
rockchip_pcie *rockchip)
        return 0;
 }

+static void rockchip_pcie_put_vpcie(struct rockchip_pcie *rockchip)
+{
+       regulator_disable(rockchip->vpcie0v9);
+       regulator_disable(rockchip->vpcie1v8);
+       if (!IS_ERR(rockchip->vpcie3v3))
+               regulator_disable(rockchip->vpcie3v3);
+       if (!IS_ERR(rockchip->vpcie12v))
+               regulator_disable(rockchip->vpcie12v);
+}
+
 static int rockchip_pcie_suspend_noirq(struct device *dev)
 {
        struct rockchip_pcie *rockchip = dev_get_drvdata(dev);
@@ -857,13 +867,17 @@ static int rockchip_pcie_suspend_noirq(struct device *dev)
                return ret;
        }

+       /* Assert PERST# before cutting endpoint power and clocks */
+       gpiod_set_value_cansleep(rockchip->ep_gpio, 0);
+
        rockchip_pcie_deinit_phys(rockchip);

        rockchip_pcie_disable_clocks(rockchip);

-       regulator_disable(rockchip->vpcie0v9);
+       /* Disable ALL PCIe regulators (0.9V, 1.8V, 3.3V, 12V) */
+       rockchip_pcie_put_vpcie(rockchip);

-       return ret;
+       return 0;
 }

 static int rockchip_pcie_resume_noirq(struct device *dev)
@@ -871,16 +885,18 @@ static int rockchip_pcie_resume_noirq(struct device *dev)
        struct rockchip_pcie *rockchip = dev_get_drvdata(dev);
        int err;

-       err = regulator_enable(rockchip->vpcie0v9);
+       /* Re-enable ALL PCIe regulators first (12V -> 3.3V -> 1.8V -> 0.9V) */
+       err = rockchip_pcie_set_vpcie(rockchip);
        if (err) {
-               dev_err(dev, "fail to enable vpcie0v9 regulator\n");
+               dev_err(dev, "failed to set vpcie regulator\n");
                return err;
        }

        err = rockchip_pcie_enable_clocks(rockchip);
        if (err)
-               goto err_disable_0v9;
+               goto err_disable_vpcie;

+       /* Re-initialize PHY, release PERST#, and train PCIe link */
        err = rockchip_pcie_host_init_port(rockchip);
        if (err)
                goto err_pcie_resume;
@@ -899,8 +915,8 @@ static int rockchip_pcie_resume_noirq(struct device *dev)
        rockchip_pcie_deinit_phys(rockchip);
 err_pcie_resume:
        rockchip_pcie_disable_clocks(rockchip);
-err_disable_0v9:
-       regulator_disable(rockchip->vpcie0v9);
+err_disable_vpcie:
+       rockchip_pcie_put_vpcie(rockchip);
        return err;
 }

> > Igor Velkov <iav@iav.lv>
>
> Thanks
> -Anand

Thanks
-Anand-

