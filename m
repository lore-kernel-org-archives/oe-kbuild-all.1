Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.9
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797879928;
	b=wsU69BPHauYA1wOWyQyjdrjdZRlD35hbUZ21fbzwMubiaLpcUgYE4QTTSiZwU9m6LJuA
	 vfJ3EQ29PfTvhuyse0i37u3Ky9amzK1XxCeHkHIhR6IRorba8+GiKs8eg3+8xkXfrA7+b
	 +IxS0yQY1RgLcTfnNq9oy+ie3YOhprLVAkyETagZnps7fFsTOfsHkRYNLIzt62F3Py7yq
	 u+PeH7xKp9pBfFgROmqfxQPTAXgVixVde4q5JcTVV8DrWSCEaOh266iTJGsv9k84bM0D3
	 M5tmq3sFOOvVjv7bU9tO8wI/j6bcaDr7sdMWUx7f6nfNH8wo1CBn1Udgdf3Qpg2cqAg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797879928;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:User-Agent;
	bh=nVQQM0QJcUlCnYrDjK9JzXT14sF6NqSBcRK/dxcTOso=;
	b=VpQcLlntJPWsYpUH/6n3l4XOK5igutBl2k0KaINsm2VjjUxfwYBEGuOoMaa5JD2y+GmL
	 3lvvehADxwcbZ8TPIcQQ276jRbQRksMg6j22iENYLYLObZd4gq5loUxHCvyIRHviOAjee
	 aLHWOGDcBuSozuYuHjamLrueievw4sd9ub+AyhPQxw8NtnvnTSBy7w7YiwfG2oNxGMyJ8
	 3Uk0Q3kI97lLKTfaJMd4bvAj7aozKAjkR8iXjoLZJBVc5sJodW3S07xC24IqnCgevg7lb
	 KDrxBwdpQZ5/oetsf76GV8BeKUopbFcCi21s/XwIsPgOpgSdzOKRAggDljPgwHFRxJw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=katJ4jJr;
	arc=none smtp.remote-ip=192.198.163.9
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.9])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1841C606AB39
	for <oe-kbuild-all@lists.linux.dev>; Mon, 21 Dec 2026 19:05:25 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1841C606AB39
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=katJ4jJr
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1797879926; x=1829415926;
  h=date:from:to:cc:subject:message-id;
  bh=nVQQM0QJcUlCnYrDjK9JzXT14sF6NqSBcRK/dxcTOso=;
  b=katJ4jJr6suYbDnCRjTETnoaCta7xMelxVPg2vuGrcgLQiGDSLTqenVs
   t2hPOi3/LgGtyv1UnxAj9qkSAGT2bqg56k0Ciie6erbNmgWx2YwdU6z79
   w2cR1CqJVv9aPyETsmeJjQP0spfk1xFFl6vzSry/NMxuZg7EKGqqa6c/k
   VjU65hUxPoSVHqPy94IQ95InKbfr9x14DrhC5MXHdlFqCuP/oIT2ZliDw
   70lc89ujbd95CCfYazKGmL1OJB2SscRmlRJUw4fjwQpDlDQnMd7p04KKy
   HrE6WQh8JPr51rvol8tJr5yXz2dgWj9KecehwzLBzJEJiPOkIx3i+fttL
   g==;
X-CSE-ConnectionGUID: 1MnZ5DK5TR6b34Y8xAeG+A==
X-CSE-MsgGUID: 8sg0nxg+T0akDCKgHm/QuQ==
X-IronPort-AV: E=McAfee;i="6800,10657,12003"; a="6842810"
X-IronPort-AV: E=Sophos;i="6.29,118,1794902400"; 
   d="scan'208";a="6842810"
Received: from orviesa010.jf.intel.com ([10.64.159.150])
  by fmvoesa103.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 21 Dec 2026 11:05:25 -0800
X-CSE-ConnectionGUID: H3Z/W93WTeya1QRAnjx25g==
X-CSE-MsgGUID: mitbMMRLRZSWL+MkmsVwQA==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,118,1794902400"; 
   d="scan'208";a="10383629"
Received: from igk-lkp-server01.igk.intel.com (HELO 13bce203e7ed) ([10.211.93.152])
  by orviesa010.jf.intel.com with ESMTP; 21 Dec 2026 11:05:23 -0800
Received: from kbuild by 13bce203e7ed with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xfihE-000000000UB-0iwD;
	Mon, 21 Dec 2026 19:05:20 +0000
Date: Mon, 21 Dec 2026 20:04:21 +0100
From: kernel test robot <lkp@intel.com>
To: cros-kernel-buildreports@googlegroups.com
Cc: oe-kbuild-all@lists.linux.dev
Subject: [android-common:android13-5.15 1/1]
 drivers/power/supply/ab8500_charger.c:3638:3: error: label 'remove_ab8500_bm'
 used but not defined
Message-ID: <20261221200027.jYrMMwTX-lkp@intel.com>
User-Agent: s-nail v14.9.25
X-Mailing-List: oe-kbuild-all@lists.linux.dev
List-Id: <oe-kbuild-all.lists.linux.dev>
List-Post: <mailto:oe-kbuild-all@lists.linux.dev>
List-Help: <mailto:oe-kbuild-all+help@lists.linux.dev>
List-Subscribe: <mailto:oe-kbuild-all+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:oe-kbuild-all+unsubscribe@lists.linux.dev>
List-Owner: <mailto:oe-kbuild-all+owner@lists.linux.dev>
Precedence: list

tree:   https://android.googlesource.com/kernel/common android13-5.15
head:   36acb32bc10dc2cc5630e28a91706e566a6a68c3
commit: 07374770937ec8bed2c2c180e555c1c83d7c5aee [1/1] power: supply: ab8500_charger: Handle detection errors
config: arm-randconfig-r2311-20261221 (https://download.01.org/0day-ci/archive/20261221/20261221200027.jYrMMwTX-lkp@intel.com/config)
compiler: arm-linux-gnueabi-gcc (GCC) 10.5.0
sparse: v0.6.5-rc1-360-g56b9aef7
reproduce (this is a W=1 build): (https://download.01.org/0day-ci/archive/20261221/20261221200027.jYrMMwTX-lkp@intel.com/reproduce)

If you fix the issue in a separate patch/commit (i.e. not just a new version of
the same patch/commit), kindly add following tags
| Reported-by: kernel test robot <lkp@intel.com>
| Closes: https://lore.kernel.org/oe-kbuild-all/20261221200027.jYrMMwTX-lkp@intel.com/

All errors (new ones prefixed by >>):

   drivers/power/supply/ab8500_charger.c: In function 'ab8500_charger_probe':
>> drivers/power/supply/ab8500_charger.c:3638:3: error: label 'remove_ab8500_bm' used but not defined
    3638 |   goto remove_ab8500_bm;
         |   ^~~~


vim +/remove_ab8500_bm +3638 drivers/power/supply/ab8500_charger.c

  3410	
  3411	static int ab8500_charger_probe(struct platform_device *pdev)
  3412	{
  3413		struct device *dev = &pdev->dev;
  3414		struct device_node *np = dev->of_node;
  3415		struct component_match *match = NULL;
  3416		struct power_supply_config ac_psy_cfg = {}, usb_psy_cfg = {};
  3417		struct ab8500_charger *di;
  3418		int charger_status;
  3419		int i, irq;
  3420		int ret;
  3421	
  3422		di = devm_kzalloc(dev, sizeof(*di), GFP_KERNEL);
  3423		if (!di)
  3424			return -ENOMEM;
  3425	
  3426		di->bm = &ab8500_bm_data;
  3427	
  3428		/* get parent data */
  3429		di->dev = dev;
  3430		di->parent = dev_get_drvdata(pdev->dev.parent);
  3431		di->autopower_cfg = of_property_read_bool(np, "autopower_cfg");
  3432		if (di->autopower_cfg && is_ab8505(di->parent)) {
  3433			dev_warn(dev, "autopower is not supported on AB8505\n");
  3434			di->autopower_cfg = false;
  3435		}
  3436	
  3437		/* Get ADC channels */
  3438		di->adc_main_charger_v = devm_iio_channel_get(dev, "main_charger_v");
  3439		if (IS_ERR(di->adc_main_charger_v)) {
  3440			ret = dev_err_probe(dev, PTR_ERR(di->adc_main_charger_v),
  3441					    "failed to get ADC main charger voltage\n");
  3442			return ret;
  3443		}
  3444		di->adc_main_charger_c = devm_iio_channel_get(dev, "main_charger_c");
  3445		if (IS_ERR(di->adc_main_charger_c)) {
  3446			ret = dev_err_probe(dev, PTR_ERR(di->adc_main_charger_c),
  3447					    "failed to get ADC main charger current\n");
  3448			return ret;
  3449		}
  3450		di->adc_vbus_v = devm_iio_channel_get(dev, "vbus_v");
  3451		if (IS_ERR(di->adc_vbus_v)) {
  3452			ret = dev_err_probe(dev, PTR_ERR(di->adc_vbus_v),
  3453					    "failed to get ADC USB charger voltage\n");
  3454			return ret;
  3455		}
  3456		di->adc_usb_charger_c = devm_iio_channel_get(dev, "usb_charger_c");
  3457		if (IS_ERR(di->adc_usb_charger_c)) {
  3458			ret = dev_err_probe(dev, PTR_ERR(di->adc_usb_charger_c),
  3459					    "failed to get ADC USB charger current\n");
  3460			return ret;
  3461		}
  3462	
  3463		/*
  3464		 * VDD ADC supply needs to be enabled from this driver when there
  3465		 * is a charger connected to avoid erroneous BTEMP_HIGH/LOW
  3466		 * interrupts during charging
  3467		 */
  3468		di->regu = devm_regulator_get(dev, "vddadc");
  3469		if (IS_ERR(di->regu)) {
  3470			ret = PTR_ERR(di->regu);
  3471			dev_err(dev, "failed to get vddadc regulator\n");
  3472			return ret;
  3473		}
  3474	
  3475		/* initialize lock */
  3476		spin_lock_init(&di->usb_state.usb_lock);
  3477		mutex_init(&di->usb_ipt_crnt_lock);
  3478	
  3479		di->autopower = false;
  3480		di->invalid_charger_detect_state = 0;
  3481	
  3482		/* AC and USB supply config */
  3483		ac_psy_cfg.of_node = np;
  3484		ac_psy_cfg.supplied_to = supply_interface;
  3485		ac_psy_cfg.num_supplicants = ARRAY_SIZE(supply_interface);
  3486		ac_psy_cfg.drv_data = &di->ac_chg;
  3487		usb_psy_cfg.of_node = np;
  3488		usb_psy_cfg.supplied_to = supply_interface;
  3489		usb_psy_cfg.num_supplicants = ARRAY_SIZE(supply_interface);
  3490		usb_psy_cfg.drv_data = &di->usb_chg;
  3491	
  3492		/* AC supply */
  3493		/* ux500_charger sub-class */
  3494		di->ac_chg.ops.enable = &ab8500_charger_ac_en;
  3495		di->ac_chg.ops.check_enable = &ab8500_charger_ac_check_enable;
  3496		di->ac_chg.ops.kick_wd = &ab8500_charger_watchdog_kick;
  3497		di->ac_chg.ops.update_curr = &ab8500_charger_update_charger_current;
  3498		di->ac_chg.max_out_volt = ab8500_charger_voltage_map[
  3499			ARRAY_SIZE(ab8500_charger_voltage_map) - 1];
  3500		di->ac_chg.max_out_curr =
  3501			di->bm->chg_output_curr[di->bm->n_chg_out_curr - 1];
  3502		di->ac_chg.wdt_refresh = CHG_WD_INTERVAL;
  3503		/*
  3504		 * The AB8505 only supports USB charging. If we are not the
  3505		 * AB8505, register an AC charger.
  3506		 *
  3507		 * TODO: if this should be opt-in, add DT properties for this.
  3508		 */
  3509		if (!is_ab8505(di->parent))
  3510			di->ac_chg.enabled = true;
  3511		di->ac_chg.external = false;
  3512	
  3513		/* USB supply */
  3514		/* ux500_charger sub-class */
  3515		di->usb_chg.ops.enable = &ab8500_charger_usb_en;
  3516		di->usb_chg.ops.check_enable = &ab8500_charger_usb_check_enable;
  3517		di->usb_chg.ops.kick_wd = &ab8500_charger_watchdog_kick;
  3518		di->usb_chg.ops.update_curr = &ab8500_charger_update_charger_current;
  3519		di->usb_chg.max_out_volt = ab8500_charger_voltage_map[
  3520			ARRAY_SIZE(ab8500_charger_voltage_map) - 1];
  3521		di->usb_chg.max_out_curr =
  3522			di->bm->chg_output_curr[di->bm->n_chg_out_curr - 1];
  3523		di->usb_chg.wdt_refresh = CHG_WD_INTERVAL;
  3524		di->usb_chg.external = false;
  3525		di->usb_state.usb_current = -1;
  3526	
  3527		mutex_init(&di->charger_attached_mutex);
  3528	
  3529		/* Init work for HW failure check */
  3530		INIT_DEFERRABLE_WORK(&di->check_hw_failure_work,
  3531			ab8500_charger_check_hw_failure_work);
  3532		INIT_DEFERRABLE_WORK(&di->check_usbchgnotok_work,
  3533			ab8500_charger_check_usbchargernotok_work);
  3534	
  3535		INIT_DELAYED_WORK(&di->ac_charger_attached_work,
  3536				  ab8500_charger_ac_attached_work);
  3537		INIT_DELAYED_WORK(&di->usb_charger_attached_work,
  3538				  ab8500_charger_usb_attached_work);
  3539	
  3540		/*
  3541		 * For ABB revision 1.0 and 1.1 there is a bug in the watchdog
  3542		 * logic. That means we have to continuously kick the charger
  3543		 * watchdog even when no charger is connected. This is only
  3544		 * valid once the AC charger has been enabled. This is
  3545		 * a bug that is not handled by the algorithm and the
  3546		 * watchdog have to be kicked by the charger driver
  3547		 * when the AC charger is disabled
  3548		 */
  3549		INIT_DEFERRABLE_WORK(&di->kick_wd_work,
  3550			ab8500_charger_kick_watchdog_work);
  3551	
  3552		INIT_DEFERRABLE_WORK(&di->check_vbat_work,
  3553			ab8500_charger_check_vbat_work);
  3554	
  3555		INIT_DELAYED_WORK(&di->attach_work,
  3556			ab8500_charger_usb_link_attach_work);
  3557	
  3558		INIT_DELAYED_WORK(&di->usb_state_changed_work,
  3559			ab8500_charger_usb_state_changed_work);
  3560	
  3561		INIT_DELAYED_WORK(&di->vbus_drop_end_work,
  3562			ab8500_charger_vbus_drop_end_work);
  3563	
  3564		/* Init work for charger detection */
  3565		INIT_WORK(&di->usb_link_status_work,
  3566			ab8500_charger_usb_link_status_work);
  3567		INIT_WORK(&di->ac_work, ab8500_charger_ac_work);
  3568		INIT_WORK(&di->detect_usb_type_work,
  3569			ab8500_charger_detect_usb_type_work);
  3570	
  3571		/* Init work for checking HW status */
  3572		INIT_WORK(&di->check_main_thermal_prot_work,
  3573			ab8500_charger_check_main_thermal_prot_work);
  3574		INIT_WORK(&di->check_usb_thermal_prot_work,
  3575			ab8500_charger_check_usb_thermal_prot_work);
  3576	
  3577	
  3578		/* Initialize OVV, and other registers */
  3579		ret = ab8500_charger_init_hw_registers(di);
  3580		if (ret) {
  3581			dev_err(dev, "failed to initialize ABB registers\n");
  3582			return ret;
  3583		}
  3584	
  3585		/* Register AC charger class */
  3586		if (di->ac_chg.enabled) {
  3587			di->ac_chg.psy = devm_power_supply_register(dev,
  3588							       &ab8500_ac_chg_desc,
  3589							       &ac_psy_cfg);
  3590			if (IS_ERR(di->ac_chg.psy)) {
  3591				dev_err(dev, "failed to register AC charger\n");
  3592				return PTR_ERR(di->ac_chg.psy);
  3593			}
  3594		}
  3595	
  3596		/* Register USB charger class */
  3597		di->usb_chg.psy = devm_power_supply_register(dev,
  3598							     &ab8500_usb_chg_desc,
  3599							     &usb_psy_cfg);
  3600		if (IS_ERR(di->usb_chg.psy)) {
  3601			dev_err(dev, "failed to register USB charger\n");
  3602			return PTR_ERR(di->usb_chg.psy);
  3603		}
  3604	
  3605		/* Request interrupts */
  3606		for (i = 0; i < ARRAY_SIZE(ab8500_charger_irq); i++) {
  3607			irq = platform_get_irq_byname(pdev, ab8500_charger_irq[i].name);
  3608			if (irq < 0)
  3609				return irq;
  3610	
  3611			ret = devm_request_threaded_irq(dev,
  3612				irq, NULL, ab8500_charger_irq[i].isr,
  3613				IRQF_SHARED | IRQF_NO_SUSPEND | IRQF_ONESHOT,
  3614				ab8500_charger_irq[i].name, di);
  3615	
  3616			if (ret != 0) {
  3617				dev_err(dev, "failed to request %s IRQ %d: %d\n"
  3618					, ab8500_charger_irq[i].name, irq, ret);
  3619				return ret;
  3620			}
  3621			dev_dbg(dev, "Requested %s IRQ %d: %d\n",
  3622				ab8500_charger_irq[i].name, irq, ret);
  3623		}
  3624	
  3625		/*
  3626		 * Check what battery we have, since we always have the USB
  3627		 * psy, use that as a handle.
  3628		 */
  3629		ret = ab8500_bm_of_probe(di->usb_chg.psy, di->bm);
  3630		if (ret)
  3631			return dev_err_probe(dev, ret,
  3632					     "failed to get battery information\n");
  3633	
  3634		/* Identify the connected charger types during startup */
  3635		charger_status = ab8500_charger_detect_chargers(di, true);
  3636		if (charger_status < 0) {
  3637			ret = charger_status;
> 3638			goto remove_ab8500_bm;
  3639		}
  3640		if (charger_status & AC_PW_CONN) {
  3641			di->ac.charger_connected = 1;
  3642			di->ac_conn = true;
  3643			ab8500_power_supply_changed(di, di->ac_chg.psy);
  3644			sysfs_notify(&di->ac_chg.psy->dev.kobj, NULL, "present");
  3645		}
  3646	
  3647		platform_set_drvdata(pdev, di);
  3648	
  3649		/* Create something that will match the subdrivers when we bind */
  3650		for (i = 0; i < ARRAY_SIZE(ab8500_charger_component_drivers); i++) {
  3651			struct device_driver *drv = &ab8500_charger_component_drivers[i]->driver;
  3652			struct device *p = NULL, *d;
  3653	
  3654			while ((d = platform_find_device_by_driver(p, drv))) {
  3655				put_device(p);
  3656				component_match_add(dev, &match,
  3657						    ab8500_charger_compare_dev, d);
  3658				p = d;
  3659			}
  3660			put_device(p);
  3661		}
  3662		if (!match) {
  3663			dev_err(dev, "no matching components\n");
  3664			return -ENODEV;
  3665		}
  3666		if (IS_ERR(match)) {
  3667			dev_err(dev, "could not create component match\n");
  3668			return PTR_ERR(match);
  3669		}
  3670	
  3671		/* Notifier for external charger enabling */
  3672		if (!di->ac_chg.enabled)
  3673			blocking_notifier_chain_register(
  3674				&charger_notifier_list, &charger_nb);
  3675	
  3676	
  3677		di->usb_phy = usb_get_phy(USB_PHY_TYPE_USB2);
  3678		if (IS_ERR_OR_NULL(di->usb_phy)) {
  3679			dev_err(dev, "failed to get usb transceiver\n");
  3680			ret = -EINVAL;
  3681			goto out_charger_notifier;
  3682		}
  3683		di->nb.notifier_call = ab8500_charger_usb_notifier_call;
  3684		ret = usb_register_notifier(di->usb_phy, &di->nb);
  3685		if (ret) {
  3686			dev_err(dev, "failed to register usb notifier\n");
  3687			goto put_usb_phy;
  3688		}
  3689	
  3690	
  3691		ret = component_master_add_with_match(&pdev->dev,
  3692						      &ab8500_charger_comp_ops,
  3693						      match);
  3694		if (ret) {
  3695			dev_err(dev, "failed to add component master\n");
  3696			goto free_notifier;
  3697		}
  3698	
  3699		return 0;
  3700	
  3701	free_notifier:
  3702		usb_unregister_notifier(di->usb_phy, &di->nb);
  3703	put_usb_phy:
  3704		usb_put_phy(di->usb_phy);
  3705	out_charger_notifier:
  3706		if (!di->ac_chg.enabled)
  3707			blocking_notifier_chain_unregister(
  3708				&charger_notifier_list, &charger_nb);
  3709		return ret;
  3710	}
  3711	

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki
